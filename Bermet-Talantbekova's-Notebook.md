# Fall 2025
## Week 12 

We will be working off the branch "callback is not working " on repo https://github.com/cps-vip/dnp3-example/blob/callback_not_working/c_api_example/dnp3-module/devices/master.py

Important seps now in python file we need to use global callback variables

#include <Python.h>
#include <inttypes.h>
#include <stddef.h>
#include <syscall.h>
#include <stdio.h>
#include <string.h>
#include <time.h>
#include <stdlib.h>
#include <stdatomic.h>
#include <pthread.h>

#include "dnp3.h"

PyObject *global_self = NULL;
PyObject *global_binary_input_callback = NULL;
static atomic_bool is_shutting_down = false;

void internal_binary_input_callback(dnp3_header_info_t info, dnp3_binary_input_iterator_t *it, void *arg) {
    printf("Ptr is: %p\n", global_binary_input_callback);
    if (atomic_load(&is_shutting_down)) {
        return;
    }
    printf("Calling callback\n");

    PyGILState_STATE gstate;
    gstate = PyGILState_Ensure();
    printf("Calling callback2\n");
    PyObject_CallNoArgs(global_binary_input_callback);
    PyGILState_Release(gstate);

    printf("Done calling callback\n");
}

static void log_message(dnp3_log_level_t level, const char *msg) {
    static PyObject *logging_library = NULL;
    static PyObject *logging_object = NULL;

    if (atomic_load(&is_shutting_down)) {
        return;
    }

    PyGILState_STATE gstate;
    gstate = PyGILState_Ensure();

    if (logging_library == NULL || logging_object == NULL) {
        logging_library = PyImport_ImportModule("logging");
        if (logging_library == NULL) {
            PyErr_Print();
            return;
        }

        logging_object = PyObject_CallMethod(logging_library, "getLogger", "s", "master");
        if (logging_object == NULL) {
            PyErr_Print();
            Py_DECREF(logging_library);
            return;
        }
    }

    PyObject *logging_message = PyUnicode_FromString(msg);
    if (logging_message == NULL) {
        PyErr_Print();
        PyGILState_Release(gstate);
        return;
    }

    const char *method_name;
    switch (level) {
        // Python's logger doesn't have a trace level
        case DNP3_LOG_LEVEL_TRACE:
        case DNP3_LOG_LEVEL_DEBUG:
            method_name = "debug";
            break;
        case DNP3_LOG_LEVEL_INFO:
            method_name = "info";
            break;
        case DNP3_LOG_LEVEL_WARN:
            method_name = "warning";
            break;
        case DNP3_LOG_LEVEL_ERROR:
            method_name = "error";
            break;
        default:
            method_name = "info";
            break;
    }

    // Returns None, which is an immortal object since Python 3.12 (https://peps.python.org/pep-0683/)
    // So no need to Py_DECREF the return value
    PyObject_CallMethod(logging_object, method_name, "O", logging_message);
    Py_DECREF(logging_message);
    PyGILState_Release(gstate);
}

static void on_log_message(dnp3_log_level_t level, const char *msg, void *ctx) {
    log_message(level, msg);
}

dnp3_logger_t get_logger() {
    return (dnp3_logger_t){
        // function pointer where log messages will be sent
        .on_message = &on_log_message,
        // no context to free
        .on_destroy = NULL,
        // optional context argument applied to all log callbacks
        .ctx = NULL,
    };
}
// ANCHOR_END: logging_callback

// ClientState listener callback
void client_state_on_change(dnp3_client_state_t state, void *arg) { 
    char *string;
    if (asprintf(&string, "ClientState = %s\n", dnp3_client_state_to_string(state)) < 0) {
        fprintf(stderr, "Failed to allocate memory for log message\n");
        return;
    }

    on_log_message(DNP3_LOG_LEVEL_INFO, string, NULL);
    free(string);
}

dnp3_client_state_listener_t get_client_state_listener()
{
    return (dnp3_client_state_listener_t){
        .on_change = &client_state_on_change,
        .on_destroy = NULL,
        .ctx = NULL,
    };
}

// PortState listener callback
void port_state_on_change(dnp3_port_state_t state, void *arg) { 
    // printf("PortState = %s\n", dnp3_port_state_to_string(state)); 
}

dnp3_port_state_listener_t get_port_state_listener()
{    
    return (dnp3_port_state_listener_t){
        .on_change = &port_state_on_change,
        .on_destroy = NULL,
        .ctx = NULL,
    };
}

// ANCHOR: read_handler
void begin_fragment(dnp3_read_type_t read_type, dnp3_response_header_t header, void *arg) {
    char* string;
    if (asprintf(&string, "Beginning fragment (broadcast: %u)\n", header.iin.iin1.broadcast) < 0) {
        fprintf(stderr, "Failed to allocate memory for log message\n");
        return;
    }
    log_message(DNP3_LOG_LEVEL_INFO, string);
    free(string);
}

void end_fragment(dnp3_read_type_t read_type, dnp3_response_header_t header, void *arg) { 
    log_message(DNP3_LOG_LEVEL_INFO, "End fragment\n");
}

void handle_binary_input(dnp3_header_info_t info, dnp3_binary_input_iterator_t *it, void *arg)
{
    // printf("Binaries:\n");
    // printf("Qualifier: %s \n", dnp3_qualifier_code_to_string(info.qualifier));
    // printf("Variation: %s \n", dnp3_variation_to_string(info.variation));

    dnp3_binary_input_t *value = NULL;
    while ((value = dnp3_binary_input_iterator_next(it))) {
        // printf("BI %u: Value=%u Flags=0x%02X Time=%" PRIu64 "\n", value->index, value->value, value->flags.value, value->time.value);
    }
}

void handle_double_bit_binary_input(dnp3_header_info_t info, dnp3_double_bit_binary_input_iterator_t *it, void *arg)
{
    // printf("Double Bit Binaries:\n");
    // printf("Qualifier: %s \n", dnp3_qualifier_code_to_string(info.qualifier));
    // printf("Variation: %s \n", dnp3_variation_to_string(info.variation));

    dnp3_double_bit_binary_input_t *value = NULL;
    while ((value = dnp3_double_bit_binary_input_iterator_next(it))) {
        // printf("DBBI %u: Value=%X Flags=0x%02X Time=%" PRIu64 "\n", value->index, value->value, value->flags.value, value->time.value);
    }
}

void handle_binary_output_status(dnp3_header_info_t info, dnp3_binary_output_status_iterator_t *it, void *arg)
{
    // printf("Binary Output Statuses:\n");
    // printf("Qualifier: %s \n", dnp3_qualifier_code_to_string(info.qualifier));
    // printf("Variation: %s \n", dnp3_variation_to_string(info.variation));

    dnp3_binary_output_status_t *value = NULL;
    while ((value = dnp3_binary_output_status_iterator_next(it))) {
        // printf("BOS %u: Value=%u Flags=0x%02X Time=%" PRIu64 "\n", value->index, value->value, value->flags.value, value->time.value);
    }
}

void handle_counter(dnp3_header_info_t info, dnp3_counter_iterator_t *it, void *arg)
{
    // printf("Counters:\n");
    // printf("Qualifier: %s \n", dnp3_qualifier_code_to_string(info.qualifier));
    // printf("Variation: %s \n", dnp3_variation_to_string(info.variation));

    dnp3_counter_t *value = NULL;
    while ((value = dnp3_counter_iterator_next(it))) {
        // printf("Counter %u: Value=%u Flags=0x%02X Time=%" PRIu64 "\n", value->index, value->value, value->flags.value, value->time.value);
    }
}

void handle_frozen_counter(dnp3_header_info_t info, dnp3_frozen_counter_iterator_t *it, void *arg)
{
    // printf("Frozen Counters:\n");
    // printf("Qualifier: %s \n", dnp3_qualifier_code_to_string(info.qualifier));
    // printf("Variation: %s \n", dnp3_variation_to_string(info.variation));

    dnp3_frozen_counter_t *value = NULL;
    while ((value = dnp3_frozen_counter_iterator_next(it))) {
        // printf("Frozen Counter %u: Value=%u Flags=0x%02X Time=%" PRIu64 "\n", value->index, value->value, value->flags.value, value->time.value);
    }
}

void handle_analog_input(dnp3_header_info_t info, dnp3_analog_input_iterator_t *it, void *arg)
{
    // printf("Analogs:\n");
    // printf("Qualifier: %s \n", dnp3_qualifier_code_to_string(info.qualifier));
    // printf("Variation: %s \n", dnp3_variation_to_string(info.variation));

    dnp3_analog_input_t *value = NULL;
    while ((value = dnp3_analog_input_iterator_next(it))) {
        // printf("AI %u: Value=%f Flags=0x%02X Time=%" PRIu64 "\n", value->index, value->value, value->flags.value, value->time.value);
    }
}

void handle_analog_output_status(dnp3_header_info_t info, dnp3_analog_output_status_iterator_t *it, void *arg)
{
    // printf("Analog Output Statuses:\n");
    // printf("Qualifier: %s \n", dnp3_qualifier_code_to_string(info.qualifier));
    // printf("Variation: %s \n", dnp3_variation_to_string(info.variation));

    dnp3_analog_output_status_t *value = NULL;
    while ((value = dnp3_analog_output_status_iterator_next(it))) {
        // printf("AOS %u: Value=%f Flags=0x%02X Time=%" PRIu64 "\n", value->index, value->value, value->flags.value, value->time.value);
    }
}

void handle_octet_strings(dnp3_header_info_t info, dnp3_octet_string_iterator_t *it, void *arg)
{
    // printf("Octet Strings:\n");
    // printf("Qualifier: %s \n", dnp3_qualifier_code_to_string(info.qualifier));
    // printf("Variation: %s \n", dnp3_variation_to_string(info.variation));

    dnp3_octet_string_t *value = NULL;
    while ((value = dnp3_octet_string_iterator_next(it))) {
        // printf("Octet String: %u: Value=", value->index);
        uint8_t *byte = dnp3_byte_iterator_next(value->value);
        while (byte != NULL) {
            // printf("%02X", *byte);
            byte = dnp3_byte_iterator_next(value->value);
        }

        // printf("\n");
    }
}

void handle_string_attr(dnp3_header_info_t info, dnp3_string_attr_t attr, uint8_t set, uint8_t variation, const char* value, void *arg)
{
    printf("String attribute: %s set: %d var: %d value: %s \n", dnp3_string_attr_to_string(attr), set, variation, value);
}
// ANCHOR_END: read_handler

// This is the version of internal_binary_input_callback that I tried with GIL enabled
// void internal_binary_input_callback(dnp3_header_info_t info, dnp3_binary_input_iterator_t *it, void *arg) {
//     printf("Ptr is: %p\n", global_binary_input_callback);
//     if (atomic_load(&is_shutting_down)) {
//         return;
//     }
//     PyGILState_STATE gstate;
//     gstate = PyGILState_Ensure();
//     printf("Acquired GIL\n");
// 
//     PyObject_CallNoArgs(global_binary_input_callback);
//     printf("Called callback\n");
// 
//     PyGILState_Release(gstate);
//     printf("Released GIL\n\n");
// }

dnp3_read_handler_t get_read_handler()
{
    return (dnp3_read_handler_t){
        .begin_fragment = &begin_fragment,
        .end_fragment = &end_fragment,
        .handle_binary_input = &internal_binary_input_callback,
        // .handle_binary_input = &handle_binary_input,
        .handle_double_bit_binary_input = &handle_double_bit_binary_input,
        .handle_binary_output_status = &handle_binary_output_status,
        .handle_counter = &handle_counter,
        .handle_frozen_counter = &handle_frozen_counter,
        .handle_analog_input = &handle_analog_input,
        .handle_analog_output_status = &handle_analog_output_status,
        .handle_octet_string = &handle_octet_strings,
        .handle_string_attr = &handle_string_attr,        
        .on_destroy = NULL,
        .ctx = NULL,
    };
}

// read callbacks
void on_read_success(dnp3_nothing_t nothing, void *arg) { printf("read success! \n"); }
void on_read_failure(dnp3_read_error_t error, void* arg) { printf("read error: %s \n", dnp3_read_error_to_string(error)); }

// Command callbacks
// ANCHOR: assoc_control_callback
void on_command_success(dnp3_nothing_t nothing, void* arg)
{
    printf("command success!\n");
}
void on_command_error(dnp3_command_error_t result, void *arg)
{
    printf("command failed: %s\n", dnp3_command_error_to_string(result));
}
// ANCHOR_END: assoc_control_callback

// time sync callbacks
void on_time_sync_success(dnp3_nothing_t nothing, void* arg) { printf("time sync success! \n"); }
void on_time_sync_error(dnp3_time_sync_error_t error, void *arg) { printf("Time sync error: %s\n", dnp3_time_sync_error_to_string(error)); }

// warm/cold restart callbacks
void on_restart_success(uint64_t delay, void *arg) { printf("restart success: %" PRIu64 "\n", delay); }
void on_restart_failure(dnp3_restart_error_t error, void* arg) { printf("Restart failure: %s\n", dnp3_restart_error_to_string(error)); }

// link status callbacks
void on_link_status_success(dnp3_nothing_t nothing, void *arg) { printf("link status success!\n"); }
void on_link_status_failure(dnp3_link_status_error_t error, void* arg) { printf("link status error: %s\n", dnp3_link_status_error_to_string(error)); }

// generic callbacks
void on_generic_success(dnp3_nothing_t delay, void *arg) { printf("%s success! \n", (const char*) arg); }
void on_generic_failure(dnp3_empty_response_error_t error, void *arg)
{
    printf("%s failure: %s\n", (const char *)arg, dnp3_empty_response_error_to_string(error));
}

// ANCHOR: association_config
dnp3_association_config_t get_association_config()
{
    dnp3_association_config_t config = dnp3_association_config_init(
        // disable unsolicited first (Class 1/2/3)
        dnp3_event_classes_all(),
        // after the integrity poll, enable unsolicited (Class 1/2/3)
        dnp3_event_classes_all(),
        // perform startup integrity poll with Class 1/2/3/0
        dnp3_classes_all(),
        // don't automatically scan Class 1/2/3 when the corresponding IIN bit is asserted
        dnp3_event_classes_none());

    config.auto_time_sync = DNP3_AUTO_TIME_SYNC_LAN;
    config.keep_alive_timeout = 60;
    return config;
}
// ANCHOR_END: association_config

// ANCHOR: association_handler
dnp3_utc_timestamp_t get_system_time(void *arg)
{
    time_t timer = time(NULL);

    return dnp3_utc_timestamp_valid(timer * 1000);
}

dnp3_association_handler_t get_association_handler()
{
    return (dnp3_association_handler_t){
        .get_current_time = get_system_time,
        .on_destroy = NULL,
        .ctx = NULL,
    };
}
// ANCHOR_END: association_handler

// ANCHOR: association_information
void task_start(dnp3_task_type_t task_type, dnp3_function_code_t fc, uint8_t seq, void *arg)
{

}

void task_success(dnp3_task_type_t task_type, dnp3_function_code_t fc, uint8_t seq, void *arg)
{
    
}

void task_fail(dnp3_task_type_t task_type, dnp3_task_error_t error, void *arg)
{
    
}

void unsolicited_response(bool is_duplicate, uint8_t seq, void *arg)
{
    
}

dnp3_association_information_t get_association_information()
{
    return (dnp3_association_information_t){
        .task_start = task_start,
        .task_success = task_success,
        .task_fail = task_fail,
        .unsolicited_response = unsolicited_response,
        .on_destroy = NULL,
        .ctx = NULL,
    };
}
// ANCHOR_END: association_information




dnp3_master_channel_config_t create_master_channel_config(int master_address)
{
    dnp3_master_channel_config_t config = dnp3_master_channel_config_init(master_address);
    config.decode_level.application = DNP3_APP_DECODE_LEVEL_OBJECT_VALUES;
    return config;
}


int add_association(dnp3_master_channel_t *channel, int outstation_addr, dnp3_association_id_t *association_id) {
    dnp3_param_error_t err =
        dnp3_master_channel_add_association(
            channel,
            outstation_addr,
            get_association_config(),
            get_read_handler(),
            get_association_handler(),
            get_association_information(),
            association_id
        );

    PyObject_CallNoArgs(global_binary_input_callback);

    if (err) {
        printf("unable to add association: %s \n", dnp3_param_error_to_string(err));
        return -1;
    }
    return 0;
}

int create_poll(dnp3_master_channel_t *channel, dnp3_association_id_t association_id) {
    dnp3_request_t *poll_request = dnp3_request_new_class(false, true, true, true);
    dnp3_poll_id_t poll_id;
    dnp3_param_error_t err = dnp3_master_channel_add_poll(channel, association_id, poll_request, 1000, &poll_id);
    dnp3_request_destroy(poll_request);
    if (err) {
        printf("unable to add poll: %s \n", dnp3_param_error_to_string(err));
        return -1;
    }
    return 0;
}

void destroy_channel(dnp3_master_channel_t *channel) {
    dnp3_master_channel_destroy(channel);
}

dnp3_master_channel_t* create_tcp_channel(dnp3_runtime_t *runtime, int master_addr, char* endpoint_socket_addr, dnp3_master_channel_config_t *config)
{
    dnp3_master_channel_t* channel = NULL;
    dnp3_endpoint_list_t* endpoints = dnp3_endpoint_list_create(endpoint_socket_addr);

    dnp3_param_error_t err = dnp3_master_channel_create_tcp(
        runtime,
        DNP3_LINK_ERROR_MODE_CLOSE,
        *config,
        endpoints,
        dnp3_connect_strategy_init(),
        get_client_state_listener(),
        &channel
    );
    dnp3_endpoint_list_destroy(endpoints);

    if (err) {
        printf("unable to create TCP channel: %s \n", dnp3_param_error_to_string(err));
        return NULL;
    }

    return channel;
}

// Initialises logger and runtime
static dnp3_runtime_t* init_runtime()
{
    dnp3_runtime_t *runtime = NULL;

    // Hopefully very minimal overhead to just keeping at INFO here, 
    // and letting the Python logger filter out anything it needs to
    dnp3_logging_config_t logging_config = {
        DNP3_LOG_LEVEL_WARN,
        DNP3_LOG_OUTPUT_FORMAT_TEXT,
        DNP3_TIME_FORMAT_NONE,  // let Python logger handle
        false,  // don't print log level, let Python logger handle
        false
    };

    dnp3_param_error_t err_log = dnp3_configure_logging(logging_config, get_logger());
    if (err_log) {
        printf("Error configuring logging: %s\n", dnp3_param_error_to_string(err_log));
        return NULL;
    }

    // Create runtime
    dnp3_runtime_config_t runtime_config = dnp3_runtime_config_init();
    runtime_config.num_core_threads = 0;  // defaults to number of cores
    dnp3_param_error_t err = dnp3_runtime_create(runtime_config, &runtime);
    if (err) {
        printf("unable to create runtime: %s \n", dnp3_param_error_to_string(err));
        return NULL;
    }
    return runtime;

}

void destroy_runtime(dnp3_runtime_t *runtime) {
    dnp3_runtime_set_shutdown_timeout(runtime, 1);
    atomic_store(&is_shutting_down, true);
    dnp3_runtime_destroy(runtime);
}

void enable_master_channel(dnp3_master_channel_t *channel) {
    dnp3_master_channel_enable(channel);
}

void disable_master_channel(dnp3_master_channel_t *channel) {
    dnp3_master_channel_disable(channel);
}


// Capsule destructor functions
static void channel_destructor(PyObject *capsule) {
    dnp3_master_channel_t *channel = PyCapsule_GetPointer(capsule, "dnp3_master_channel_t");
    if (channel) {
        dnp3_master_channel_destroy(channel);
    }
}

static void config_destructor(PyObject *capsule) {
    dnp3_master_channel_config_t *config = PyCapsule_GetPointer(capsule, "dnp3_master_channel_config_t");
    if (config) {
        free(config); // Assuming malloc was used to allocate config
    }
}

// Python wrapper functions
static PyObject* py_create_master_channel_config(PyObject *self, PyObject *args) {
    int master_address;
    if (!PyArg_ParseTuple(args, "i", &master_address)) {
        return NULL; // TypeError is raised by PyArg_ParseTuple
    }
    dnp3_master_channel_config_t config = create_master_channel_config(master_address);
    dnp3_master_channel_config_t *config_ptr = (dnp3_master_channel_config_t*)malloc(sizeof(dnp3_master_channel_config_t));
    if (!config_ptr) {
        PyErr_NoMemory();
        return NULL;
    }
    *config_ptr = config; // Copy the struct
    return PyCapsule_New((void*)config_ptr, "dnp3_master_channel_config_t", config_destructor);
}


static PyObject* py_create_tcp_channel(PyObject *self, PyObject *args) {
    PyObject *runtime_capsule;
    int master_addr;
    const char *endpoint_socket_addr_str;
    PyObject *config_capsule;

    if (!PyArg_ParseTuple(args, "OisO", &runtime_capsule, &master_addr, &endpoint_socket_addr_str, &config_capsule)) {
        return NULL;
    }

    dnp3_runtime_t *runtime = PyCapsule_GetPointer(runtime_capsule, "dnp3_runtime_t");
    if (runtime == NULL) {
        PyErr_SetString(PyExc_TypeError, "Invalid runtime capsule");
        return NULL;
    }
    dnp3_master_channel_config_t *config = PyCapsule_GetPointer(config_capsule, "dnp3_master_channel_config_t");
    if (config == NULL) {
        PyErr_SetString(PyExc_TypeError, "Invalid config capsule");
        return NULL;
    }
    char *endpoint_socket_addr = strdup(endpoint_socket_addr_str);
    if (!endpoint_socket_addr) {
        PyErr_NoMemory();
        return NULL;
    }

    dnp3_master_channel_t *channel = create_tcp_channel(runtime, master_addr, endpoint_socket_addr, config);
    free(endpoint_socket_addr); // Free the duplicated string
    if (channel == NULL) {
        Py_RETURN_NONE;
    }
    return PyCapsule_New((void*)channel, "dnp3_master_channel_t", channel_destructor);
}


static PyObject* py_init_runtime(PyObject *self, PyObject *Py_UNUSED(ignored)) {
    dnp3_runtime_t *runtime = init_runtime();
    if (runtime == NULL) {
        Py_RETURN_NONE;
    }
    return PyCapsule_New((void*)runtime, "dnp3_runtime_t", NULL);
}


static PyObject* py_destroy_runtime(PyObject *self, PyObject *args) {
    PyObject *runtime_capsule;
    if (!PyArg_ParseTuple(args, "O", &runtime_capsule)) {
        return NULL;
    }
    dnp3_runtime_t *runtime = PyCapsule_GetPointer(runtime_capsule, "dnp3_runtime_t");
    if (runtime == NULL) {
        PyErr_SetString(PyExc_TypeError, "Invalid runtime capsule");
        return NULL;
    }
    destroy_runtime(runtime);
    Py_RETURN_NONE;
}


static PyObject* py_destroy_channel(PyObject *self, PyObject *args) {
    PyObject *channel_capsule;
    if (!PyArg_ParseTuple(args, "O", &channel_capsule)) {
        return NULL;
    }
    dnp3_master_channel_t *channel = PyCapsule_GetPointer(channel_capsule, "dnp3_master_channel_t");
    if (channel == NULL) {
        PyErr_SetString(PyExc_TypeError, "Invalid channel capsule");
        return NULL;
    }
    destroy_channel(channel);
    Py_RETURN_NONE;
}


static PyObject* py_enable_master_channel(PyObject *self, PyObject *args) {
    PyObject *channel_capsule;
    if (!PyArg_ParseTuple(args, "O", &channel_capsule)) {
        return NULL;
    }
    dnp3_master_channel_t *channel = PyCapsule_GetPointer(channel_capsule, "dnp3_master_channel_t");
    if (channel == NULL) {
        PyErr_SetString(PyExc_TypeError, "Invalid channel capsule");
        return NULL;
    }
    enable_master_channel(channel);
    Py_RETURN_NONE;
}


static PyObject* py_disable_master_channel(PyObject *self, PyObject *args) {
    PyObject *channel_capsule;
    if (!PyArg_ParseTuple(args, "O", &channel_capsule)) {
        return NULL;
    }
    dnp3_master_channel_t *channel = PyCapsule_GetPointer(channel_capsule, "dnp3_master_channel_t");
    if (channel == NULL) {
        PyErr_SetString(PyExc_TypeError, "Invalid channel capsule");
        return NULL;
    }
    disable_master_channel(channel);
    Py_RETURN_NONE;
}


static PyObject* py_add_association(PyObject *self, PyObject *args) {
    PyObject *channel_capsule;
    int outstation_addr;
    if (!PyArg_ParseTuple(args, "Oi", &channel_capsule, &outstation_addr)) {
        return NULL;
    }
    dnp3_master_channel_t *channel = PyCapsule_GetPointer(channel_capsule, "dnp3_master_channel_t");
    if (channel == NULL) {
        PyErr_SetString(PyExc_TypeError, "Invalid channel capsule");
        return NULL;
    }
    dnp3_association_id_t association_id;
    int result = add_association(channel, outstation_addr, &association_id);

    // dnp3_header_info_t x;
    // internal_binary_input_callback(x, NULL, NULL);

    if (result != 0) {
        return PyLong_FromLong(-1); // Indicate error in Python as well
    }
    return PyLong_FromLong(association_id.address); // Return association ID address as Python integer
}


static PyObject* py_create_poll(PyObject *self, PyObject *args) {
    PyObject *channel_capsule;
    int association_id_address; // Expecting association_id.address as integer from Python
    if (!PyArg_ParseTuple(args, "Oi", &channel_capsule, &association_id_address)) {
        return NULL;
    }
    dnp3_master_channel_t *channel = PyCapsule_GetPointer(channel_capsule, "dnp3_master_channel_t");
    if (channel == NULL) {
        PyErr_SetString(PyExc_TypeError, "Invalid channel capsule");
        return NULL;
    }
    dnp3_association_id_t association_id;
    association_id.address = (uint16_t)association_id_address; // Construct dnp3_association_id_t from address
    int result = create_poll(channel, association_id);
     if (result != 0) {
        return PyLong_FromLong(-1); // Indicate error in Python as well
    }
    return PyLong_FromLong(0);
}


static PyObject* add_binary_input_callback(PyObject *self, PyObject *args) {
    if (!PyArg_ParseTuple(args, "O", &global_binary_input_callback)) {
        printf("Bad argument\n");
        return 0;
    }

    global_self = self;

    // determine whether the object is in fact callable
    if (!PyCallable_Check(global_binary_input_callback)) {
        printf("Bad callback\n");
        return 0;
    }
    Py_RETURN_NONE;
}

// Method definitions for the module
static PyMethodDef Dnp3Methods[] = {
    {"create_master_channel_config", py_create_master_channel_config, METH_VARARGS, "Create master channel config(master_address)-> config_capsule"},
    {"create_tcp_channel", py_create_tcp_channel, METH_VARARGS, "Create TCP channel(runtime_capsule, master_addr, endpoint_socket_addr, config_capsule) -> channel_capsule"},
    {"init_runtime", py_init_runtime, METH_NOARGS, "Initialize runtime() -> runtime_capsule"},
    {"destroy_runtime", py_destroy_runtime, METH_VARARGS, "Destroy runtime(runtime_capsule)"},
    {"destroy_channel", py_destroy_channel, METH_VARARGS, "Destroy channel(channel_capsule)"},
    {"enable_master_channel", py_enable_master_channel, METH_VARARGS, "Enable master channel(channel_capsule)"},
    {"disable_master_channel", py_disable_master_channel, METH_VARARGS, "Disable master channel(channel_capsule)"},
    {"add_association", py_add_association, METH_VARARGS, "Add association(channel_capsule, outstation_addr) -> association_id_address"},
    {"create_poll", py_create_poll, METH_VARARGS, "Create poll(channel_capsule, association_id_address)"},
    {"add_binary_input_callback", add_binary_input_callback, METH_VARARGS, "Set binary input handler"},
    {NULL, NULL, 0, NULL}        /* Sentinel */
};

// Module definition structure
static struct PyModuleDef dnp3module = {
    PyModuleDef_HEAD_INIT,
    "dnp3_master",
    "DNP3 Master extension module",
    -1,
    Dnp3Methods
};

// Module initialization function
PyMODINIT_FUNC
PyInit_master(void)
{
    return PyModule_Create(&dnp3module);
}


master.py
from .outstation import Outstation
from .device import Device, DeviceState

from dnp3 import master

class Master(Device):
    def __init__(self, name: str, master_dnp3_addr: int):
        super().__init__(name)
        self._master_dnp3_addr = master_dnp3_addr

        self._runtime = master.init_runtime()
        self._config = master.create_master_channel_config(master_dnp3_addr)
        master.add_binary_input_callback(self.handle_outstation_binary_input)

        self._channels = {}
        self.state = DeviceState.INITIALIZED
        self.num_times_called = 0

    def create_channel(self, outstation_dnp3_addr: int, outstation_socket_addr: str):
        # Typically one association per channel:
        # https://docs.stepfunc.io/dnp3/1.6.0/guide/docs/api/master/terminology
        master_channel = master.create_tcp_channel(self._runtime, self._master_dnp3_addr, outstation_socket_addr, self._config)
        association_id = master.add_association(master_channel, outstation_dnp3_addr)
        if association_id == -1:
            raise Exception('Unable to create association')

        # Note: in the C API, the association ID is the same as the outstation 
        # address, meaning we wouldn't need the dict to also store the association ID. 
        # However, better practice to assume that this could change.
        self._channels[outstation_dnp3_addr] = (master_channel, association_id)

        master.create_poll(master_channel, association_id)

    def add_outstations(self, outstations: list[Outstation]):
        for outstation in outstations:
            self.create_channel(outstation._outstation_addr, outstation._socket_addr)

    # Implement abstract method in Device base class
    def activate(self) -> None:
        # For now, activate/deactivate/destroy will do for every channel
        if self.state == DeviceState.INITIALIZED or self.state == DeviceState.INACTIVE:
            for channel, _ in self._channels.values():
                master.enable_master_channel(channel)
            self.state = DeviceState.ACTIVE
        else:
            raise Exception("Cannot activate Master from state")

    def activate_outstation(self, outstation: Outstation):
        master.enable_master_channel(self._channels[outstation._outstation_addr][0])

    def deactivate_outstation(self, outstation: Outstation):
        master.disable_master_channel(self._channels[outstation._outstation_addr][0])

    # Implement abstract method in Device base class
    def deactivate(self) -> None:
        if self.state != DeviceState.ACTIVE:
            raise Exception("Trying to deactivate master from bad state")

        print(f'Number of times binary input callback called: {self.num_times_called}')
        for channel, _ in self._channels.values():
            master.disable_master_channel(channel)
        self.state = DeviceState.INACTIVE

    # Implement abstract method in Device base class
    def destroy(self) -> None:
        if self.state != DeviceState.INACTIVE:
            raise Exception("Trying to destroy master from bad state")

        master.destroy_runtime(self._runtime)
        self.state = DeviceState.DESTROYED

    def handle_outstation_binary_input(self):
        print('Got a binary input from an outstation!', flush=True)
        self.num_times_called += 1

I am Bermet, and I do not know what to do 


What you and Bermet are working on is something more complicated than what Piper is. Piper's code just directly calls C methods that update database values in the outstation. You on the other hand want to write functions that add Python callback functions to the outstation (master in Bermet's case). What I mean by this:

When a device receives values, it needs to know how to act. Currently, the code just logs what value it got, but in a real-world substation, the device will need to appropriately act upon that info. The way this is done in the dnp3 library is that you pass function pointers to the functions that will get called when a new value is received. These are called callback functions. Here's what this looks like in the code (outstation.c:596 in c_api_example):

dnp3_outstation_t* add_outstation(dnp3_outstation_server_t *server, dnp3_address_filter_t *filter, dnp3_outstation_config_t *config) {
    dnp3_outstation_t *outstation = NULL;
    dnp3_param_error_t err = dnp3_outstation_server_add_outstation(
        server,
        *config,
        get_outstation_application(),
        get_outstation_information(),
        get_control_handler(),
        get_connection_state_listener(),
        filter,
        &outstation
    );
...

This code instantiates the main dnp3_outstation_t struct with a dnp3_control_handler_t, given by the get_control_hander method. This looks like:

dnp3_control_handler_t get_control_handler() {
    return (dnp3_control_handler_t){
        .begin_fragment = &begin_fragment,
        .end_fragment = &end_fragment,
        .select_g12v1 = &select_g12v1,
        .operate_g12v1 = &operate_g12v1,
        ...
        .select_g41v4 = &select_g41v4,
        .operate_g41v4 = &operate_g41v4,
        .on_destroy = NULL,
        .ctx = NULL,
    };
}
This is making a struct of function pointers (e.g., select_g12v1 is a function name, which we get a pointer to via &).
Then whenever the outstation receives a new SELECT command for a group 12 variation 1 (Binary Command) from the master, it will call the select_g12v1 method, passing in values like the actual command.
Your job is then to allow the device modeling team to write these callback functions in Python so they can handle new data/commands in a higher-level language.
The way to do this will be by creating methods in the C extension module that will set these callbacks functions. The Python code should be able to call these methods to set the callback to a Python function. You will need to require this to happen before the outstation object is created (since the dnp3_control_handler_t is passed to the dnp3_outstation_server_add_outstation method). You can do this by adding a similar Python class to the dnp3_control_handler_t as a parameter of the Outstation class constructor.
Kaden — 3/28/25, 5:12 PM
Bermet, a very similar thing happens in the Master. Instead of a control_handler, it is called a read_handler. In master.c, you can find very similar code such as this:
dnp3_read_handler_t get_read_handler()
{
    return (dnp3_read_handler_t){
        .begin_fragment = &begin_fragment,
        .end_fragment = &end_fragment,
        .handle_binary_input = &handle_binary_input,
        ...
        .handle_octet_string = &handle_octet_strings,
        .handle_string_attr = &handle_string_attr,        
        .on_destroy = NULL,
        .ctx = NULL,
    };
}

int add_association(dnp3_master_channel_t *channel, int outstation_addr, dnp3_association_id_t *association_id) {
    dnp3_param_error_t err =
        dnp3_master_channel_add_association(
            channel,
            outstation_addr,
            get_association_config(),
            get_read_handler(),
            get_association_handler(),
            get_association_information(),
            association_id
        );
...
 
I'd encourage the two of you to work together to figure out how to get it working since your tasks are so similar. As always, feel free to ask me for help. Also these resources will be very useful: ⁠subteam-dm-networking
Read 8 web pages
Based on your code and the task description, I can see you're working on allowing Python callback functions to handle DNP3 data in a master station. The main issue is that while you've set up the callback infrastructure, the Python callback isn't being properly triggered when binary input data arrives from outstations.

🔧 Understanding the Problem

In your current implementation:

master.py defines handle_outstation_binary_input() as the Python callback and registers it via master.add_binary_input_callback()
master.c stores this callback in global_binary_input_callback and attempts to call it from internal_binary_input_callback()
The C code manually calls PyObject_CallNoArgs(global_binary_input_callback) in add_association(), which works for testing
However, the callback doesn't trigger automatically when actual binary input data is received from outstations
The core issue is in your get_read_handler() function, where you've registered &internal_binary_input_callback for binary input handling, but there might be issues with how the DNP3 library bridges this to your Python code.

💡 Suggested Solution Approach

Here's how to properly connect the DNP3 data flow to your Python callbacks:

1. Fix the Read Handler Registration

In master.c, ensure your internal_binary_input_callback is properly handling the DNP3 data and bridging to Python:

c
void internal_binary_input_callback(dnp3_header_info_t info, dnp3_binary_input_iterator_t *it, void *arg) {
    if (atomic_load(&is_shutting_down)) {
        return;
    }
    
    // Process the actual DNP3 binary input data
    dnp3_binary_input_t *value = NULL;
    while ((value = dnp3_binary_input_iterator_next(it))) {
        // You can extract and pass meaningful data to Python here
        printf("BI %u: Value=%u Flags=0x%02X\n", value->index, value->value, value->flags.value);
    }
    
    // Bridge to Python callback
    PyGILState_STATE gstate = PyGILState_Ensure();
    
    if (global_binary_input_callback && PyCallable_Check(global_binary_input_callback)) {
        // Consider passing actual data instead of NoArgs
        PyObject_CallNoArgs(global_binary_input_callback);
    }
    
    PyGILState_Release(gstate);
}
2. Verify Data Acquisition Configuration

DNP3 masters can receive data through different mechanisms:

Polling: Master periodically requests data from outstations
Unsolicited Responses: Outstations automatically report changed data
Check that your polling configuration in create_poll() is correct and that outstations are actually sending binary input data.

3. Add Debugging to Verify Data Flow

Add more comprehensive logging to trace the data flow:

c
void internal_binary_input_callback(dnp3_header_info_t info, dnp3_binary_input_iterator_t *it, void *arg) {
    printf("Binary input callback triggered\n");
    printf("Qualifier: %s, Variation: %s\n", 
           dnp3_qualifier_code_to_string(info.qualifier),
           dnp3_variation_to_string(info.variation));
    
    // Rest of your implementation...
}
4. Check Python-C Bridge State

Ensure the Python Global Interpreter Lock (GIL) management is robust and that your Python environment isn't blocking callback execution.

📚 Key DNP3 Concepts to Verify

From the DNP3 documentation, make sure you understand:

ReadHandler Interface: This is the mechanism for passing measurement data to user code
Data Flow: Callbacks occur in sequence: begin_fragment → handle_* methods → end_fragment
Event-Based Data: DNP3 uses event-based reporting where only changed data is transmitted
🎯 Next Steps

Add the debugging code above to verify if internal_binary_input_callback is being called at all
Check your outstation configuration to ensure it's actually sending binary input data with the correct addressing
Verify the polling mechanism - your current poll requests class data but ensure binary inputs are included
Test with known data from your outstations to isolate whether the issue is in data transmission or callback handling
The fact that manual calling works suggests the Python-C bridge is functioning, so focus on why the DNP3 library isn't triggering your callbacks when actual data arrives.

Would you like me to help you debug any of these specific areas, or do you have questions about the DNP3 data flow concepts?
But it looks like there ea lot of handlers and I need to write more?
Yes, you're absolutely right! Looking at your code, there are multiple handlers that need to be implemented to fully handle all the different types of DNP3 data that a master can receive.

📋 The Handler Landscape

In your master.c, you have this get_read_handler() function that defines callbacks for 8 different data types:

c
dnp3_read_handler_t get_read_handler()
{
    return (dnp3_read_handler_t){
        .begin_fragment = &begin_fragment,
        .end_fragment = &end_fragment,
        .handle_binary_input = &internal_binary_input_callback,
        .handle_double_bit_binary_input = &handle_double_bit_binary_input,
        .handle_binary_output_status = &handle_binary_output_status,
        .handle_counter = &handle_counter,
        .handle_frozen_counter = &handle_frozen_counter,
        .handle_analog_input = &handle_analog_input,
        .handle_analog_output_status = &handle_analog_output_status,
        .handle_octet_string = &handle_octet_strings,
        .handle_string_attr = &handle_string_attr,        
        .on_destroy = NULL,
        .ctx = NULL,
    };
}
🎯 What You Need to Implement

You currently have only implemented the binary input callback (internal_binary_input_callback), but you need Python callbacks for all these data types:

Binary Input ✅ (partially done)
Double-bit Binary Input ❌
Binary Output Status ❌
Counter ❌
Frozen Counter ❌
Analog Input ❌
Analog Output Status ❌
Octet Strings ❌
String Attributes ❌

For each data type, you need to:

1) Extract the data from the DNP3 iterator
2) Convert to Python objects
3) Call the appropriate Python callback

## Week 11

Installation Steps

Clone this repo: git clone https://github.com/cps-vip/cps-cosimulation-env.git
Go into the repo: cd cps-cosimulation-env
Switch to the Networking_team branch: git switch Networking_team
Update the Git submodules: git submodule update --init --recursive
Build the Docker image: docker build --platform=linux/amd64 -t cps-cosimulation-env:latest .
Run the Docker container: docker run -it --rm --name cps-vip --platform linux/amd64 -v .:/home/vip/cps-cosimulation-env cps-cosimulation-env:latest /bin/bash
Run the one-time setup script: ./setup.sh. Warning - this will take a long time.

<img width="570" height="349" alt="image" src="https://github.com/user-attachments/assets/9ba89bf9-4269-4262-ba9b-a16677314e0f" />

Running into the issue after running the command docker run -it --rm --name cps-vip --platform linux/amd64 -v .:/home/vip/cps-cosimulation-env cps-cosimulation-env:latest /bin/bash


## Week 9

<img width="542" height="234" alt="image" src="https://github.com/user-attachments/assets/eb0eb3e3-d5c2-4fed-aa06-84367d0bc65e" />
Working on installing ROS-HELICS Docker container with both the cps-cosimulation-env repo and dnp3-example repo.


## Week 8 Midterm Paper 

Following the DNP3 implementation guide, this means configuring our outstation servers with a specific TlsServerConfig. This isn't just an abstract concept; it involves concrete setup steps:

- Certificate-Based Authentication: Each outstation will be configured with its own unique X.509 certificate and private key, typically loaded from PEM files on the server's filesystem.  

-- Example: An outstation for a "Circuit Breaker 1A" would load its identity from breaker_1a_cert.pem and breaker_1a_key.pem.

- Enforcing Mutual Authentication: The real security boost comes from configuring mutual TLS. The outstation's TLS configuration will have the peer_cert_path parameter set, pointing to a file containing the Certificate Authority (CA) that issued the master station's certificate.

-- Example: The outstation is configured with peer_cert_path = "trusted_master_ca.pem". When a master connects, the outstation will verify that the master's certificate is signed by this trusted CA. This two-way check ensures only authorized masters can connect, effectively locking out impersonators.
- Control Over Protocols and Encryption: We can enforce modern security standards by configuring the TLS server to use specific protocols like TLS 1.2 and strong cipher suites that support Forward Secrecy. This ensures that each session uses a unique key, so a compromised long-term key cannot decrypt past communications.

## Week 7 

https://www.overleaf.com/9167837843pcxktnzrqdsg#c007bd 

This link  how to configure a DNP3 outstation to act as a TLS server, enabling secure encrypted communications between masters and outstations.


Core Requirements:

- Must create a TlsServerConfig object
- Need X.509 certificate and private key files (PEM format)
- Can enable mutual authentication (client certificate verification)
- Server Configuration:

text
TlsServerConfig {  
    certificate_path: "server_cert.pem",  
    private_key_path: "server_key.pem",   
    peer_cert_path: "client_ca.pem"  // for mutual auth. 
}. 
Security Features:    

- Supports TLS 1.2 and TLS 1.3
- Configurable cipher suites
- Optional mutual certificate authentication
- Certificate chain verification


Implementation Flow:  

1) Load server certificate and private key
2) Optionally configure client CA for mutual auth
3) Create TLS server configuration
4) Apply to outstation connection
5) Outstation now accepts only TLS-secured connections. 
Key Benefit: Provides transport-layer encryption that secures the entire DNP3 session, not just application data.

## Week 6
Today I worked with the c_api_example/dnp3-module to understand how the fault handling works. I tried to set up the fault dump, but the module did not behave as expected. The current problem seems to be with how the fault is being triggered or logged, and I need to trace the flow to see where it breaks. The next step will be to check the module configuration and review the debug logs to pinpoint the root cause of the fault.

## Week 5
Kaden and I worked on duplicating the set fault problem with Python Threading on virtual env
<img width="1048" height="516" alt="image" src="https://github.com/user-attachments/assets/3d38e359-2fe2-4a20-af3f-6b03415d291b" />
<img width="755" height="376" alt="image" src="https://github.com/user-attachments/assets/9c88bcbd-5b84-4123-9202-9b5c0375b383" />



## Week 4
Me and Alex with help of Kaden are worked on figuring out the segfaulting issue with the extension module.
 https://github.com/cps-vip/dnp3-example/tree/callback_not_working

We followed the steps for the README in the c_api_example/dnp3-module directory in a Linux VM.


## Week 3
Worked on goals for the networking team to work on this semester.
With new cybersecurity team we decided to work on what our "Threat Objectives" are
The reason we do this is because we do not have luxury to protect substation with every portable threats
Out LONG-TERM goals for this semester:
1) Accurately model all communication within a substation

2) Model inter-substation and inter-protocol communication

3) Research substation network security

4) Develop novel security approaches

Out SHORT-TERM goals for this semester:

1) Design and implement DNP3 outstation API in cosimulation repository

2) Architect network structure within substation

3) Integrate communication with HELICS

4) Work with device modeling team to accurately model behavior of Master


## Week 2
We went through overall introduction to the power grid system
- Transmission --> done via PyPower
- Substation --> done via 
- Distribution --> done via Grid lab D
- Broker --> responsible for managing all three above.
- Communication --> Helicks



# Spring 2025
## Week 1
* 1st meeting on Thursday, 1/9
> Introduction to team; joined the Discord Server and completed the welcome quiz
> Learned basics about power grid and maintenance
* Individual time
> Read through syllabus; added important dates to calendar

## Week 2

* 2nd meeting on Thursday, 1/16
> Joined the Device Modeling sub-team, chose extra meeting date (Firdays, 4pm)
* Introduction to kick-off presentation requirements
> Learned more about specific tasks within Overall team
> ROS (robot operating system simulator)
> HELICS (program that coordinates and interfaces other simulation programs)
> Gridlab D (physics simulator)
> Gazebo (physical visualization simulator)
> Individual time
 
## Week 3
* Task 1 - DNP3 Documantation
> Kaden provided a reading for DNP3, to gain better understanding of DNP3 protocol, library, and usage.


### DNP3 Documantation 

* Goal - Model how networking works in a substation (and potentially between multiple substations). The long term goal is to do security research on substation networking, but that will come after we've established an accurate simulation.

Quick run down on OSI layers

<img width="354" alt="image" src="https://github.com/user-attachments/assets/6e3668ae-0ddc-4a6a-b389-ae99b176f639" />

### DNP3

DNP3 is a specialized networking protocol made for communication within a substation. We use DNP3 over the TCP/IP stack, but DNP3 can also run independently of TCP/IP, using its own link layer and transport layer. DNP3 packets still contain this link and transport layer information as a historic relic.

* Important Links
> Networking branch - https://github.com/cps-vip/cps-cosimulation-env/tree/Networking_team
<img width="400" alt="image" src="https://github.com/user-attachments/assets/abbf307a-cc55-436a-9923-5a6397747b44" />

> Master file - https://github.com/cps-vip/cps-cosimulation-env/blob/Networking_team/device_modeling/src/station_level/master.py
<img width="304" alt="image" src="https://github.com/user-attachments/assets/2d0dd403-e9a6-45b0-8f2b-cdd4a64d17ca" />

> Outstation - https://github.com/cps-vip/cps-cosimulation-env/blob/Networking_team/device_modeling/src/dnp3/dnp3_outstation.py
<img width="322" alt="image" src="https://github.com/user-attachments/assets/66c44dad-de71-4a86-9888-0b198f495dca" />

There are two ways to call the Rust library from Python:

1) Use a third-party library like PyO3 and Maturin to directly call Rust from Python, or
2) Utilize one of the existing foreign function interfaces (FFI)

Kaden used the 2nd option

The Rust library exposes functions that you can call from C, which we then call from Python. Kaden created an [example repo](https://github.com/cps-vip/dnp3-example) to demonstrate this working.

<img width="876" alt="image" src="https://github.com/user-attachments/assets/b441df43-5d2f-49d4-9791-b1b3cd4f10d8" />

### Where to Start
*  While not necessary for what we are doing, get the simple_gridlabd_example working (see the instructions on the main README for this repo) - WORKING
* Read up on the OSI model and TCP/IP basics if you aren’t already familiar - DONE
*  Learn the basics of DNP3 Take a look at the [Rust library's documentation](https://docs.stepfunc.io/dnp3/1.6.0/guide/docs/dnp3/) - WORKING
* Understand what's happening in the DNP3 [example repo](https://github.com/cps-vip/dnp3-example) - 


**Potential Areas of Work**

**Understanding DNP3 better** - Most of the stuff we’ve worked on so far hasn’t required knowing how you use DNP3 in practice since the Rust library handles all of that for us. Having someone proficient in DNP3 would be extremely useful, even if it’s just to explain details to the people who will be implementing it.

**Python API and Implementation** - We need to determine how a substation device will interface with the Rust library. This involves creating more methods in the [Outstation class](https://github.com/cps-vip/cps-cosimulation-env/blob/Networking_team/device_modeling/src/dnp3/dnp3_outstation.py) that individual devices can call.

**C work** - Since we call the Rust library through the C FFI, we need to do some work in C. This mostly involves wrapping the existing C functions in a way that’s easier to call from Python.

**HELICS integration** - Somehow, the substation needs to communicate with the rest of the cosimulation through HELICS. We need to determine how to do this. For example, does every substation device publish to HELICS, or does everything go through the Master station? Another problem here is timing - we want **DNP3 timestamps** to be consistent with the rest of the cosimulation.

**Human-Machine Interface** - Real substations have GUIs to interact with the devices in the substation. Currently, we have no progress or even a starting point for this, but it will need to be done at some point.

**Inter-substation and inter-protocol communication** - So far, we are building code around one substation and one communication protocol. In the future, we may want to be able to model multiple substations and other protocols. The current design accommodates inter-substation communication by having the Master inherit from the Substation class, and inter-protocol communication can be done through a data concentrator device. This is long-term and so lower priority.


DNP3- Research 

DNP3 (Distributed Network Protocol) is a communication protocol for SCADA systems in utilities (electric, water).

* Efficient: Handles large data with low latency.
* Reliable: Ensures error-checked, validated data.
* Interoperable: Connects devices from different manufacturers.
* Secure: Modern versions support encryption/authentication.


DNP3 (Distributed Network Protocol) is like the “language” that devices in a utility network (power, water, etc.) use to talk to each other. It’s commonly used in SCADA systems (those big control systems that keep critical infrastructure running).

1. Using DNP3 in Python:
Substation devices are programmed in Python. To use DNP3 with Python, they needed a library.
Two libraries existed before: **dnp3-python** and **pydnp3**. Both relied on a tool called opendnp3, but that tool was discontinued in 2022.

2. Switch to Rust:
The maintainers of opendnp3 (Step Function I/O) created a new library written in Rust, called simply DNP3.
Since there wasn’t a direct way to use this new Rust-based library in Python, the team decided to build a Python wrapper for it.

3. How did they connect Rust to Python?
They used an FFI (Foreign Function Interface) approach. This means they treated the Rust library as if it were a C library (because Rust can expose C-compatible functions). Then, Python can call those C functions, indirectly using Rust.


### DEVICES ??????? What Devices, or devices that Chungman and Maria are working on?
-  sensors 
-  breakers 
-  other control devices used in utilities like electricity and water systems.

**Master:** This is the central controller or device that sends requests for data and controls the outstations.
**Outstation:** These are the field devices (sensors, relays, remote terminal units) that respond to requests from the master. They collect and report data such as temperatures, voltages, etc.

**Data Points**
1. binaryValue (c_bool): (1 for ON, 0 for OFF).
2. doubleBitBinaryValue (c_uint32): An enumerated value (usually 0-3)
3. binaryOutputStatusValue (c_bool): Similar to binaryValue but  (ON or OFF).
4. counterValue (c_uint32): A 32-bit unsigned integer, representing a counter 
5. frozenCounterValue (c_uint32): Similar to counterValue, but the counter is "frozen" (i.e., a snapshot of the counter's value taken at a certain time).
6. analogValue (c_double): A double-precision floating-point value representing analog measurements, such as temperature, voltage, etc.
7. analogOutputStatusValue (c_double): Similar to analogValue, but for analog outputs. It can represent things like the current output status of a control.

MASTER DNP3

- The **client_state_on_change** callback handles client state changes, which prints the new state whenever it changes. 
- The **port_state_on_change** callback is structured well for printing port state changes
STEP 1
<img width="727" alt="image" src="https://github.com/user-attachments/assets/79c2da30-9961-4079-bea2-d364c5035c68" />



# Week 4 

## Working on Example 
### Example : https://github.com/cps-vip/dnp3-example

- downloaded Cmake
<img width="683" alt="image" src="https://github.com/user-attachments/assets/4138288b-1cda-4005-881d-e1a6d0a9b643" />
- Countered issues being not compatible MAC architecture 
<img width="792" alt="image" src="https://github.com/user-attachments/assets/09c25d79-46fb-4045-9a61-df528931acd3" />
 

### Runing grid-lab
- nix flake issue with M3 chip, even if I have permissions set
![image](https://github.com/user-attachments/assets/6bfe046a-7ac5-43d5-8dc1-b7493ed71572)

![image](https://github.com/user-attachments/assets/105cd35a-a3c4-424d-9034-d9c00f06fcc7)




## Bash & zsh Terminals
### Basic Navigation & File Management
- pwd	Print the current directory.
- ls	List files in the directory.
- ls -la	List all files, including hidden, with details.
- cd <dir>	                Change directory.
- cd -	                        Go back to the last directory.
- mkdir <dir>	                Create a new directory.
- touch <file>              	Create an empty file.
- rm <file>	                Remove a file.
- rm -rf <dir>              	Force delete a directory and its contents.
- cp <source> <destination>	Copy files or directories.
- mv <source> <destination>	Move or rename files.

### Process Management
- top or htop.   Display active processes (htop is more user-friendly).
- kill <PID>.    Terminate a process by PID. 
- kill -9 <PID>  Force kill a process. 
- jobs           List background jobs. 
- fg <job_id>         Bring a background job to the foreground.
- bg <job_id>.        Resume a job in the background.
- nohup <command> &   Run a command immune to logouts.


### Netwokring commands 
- curl -O <URL>	        Download a file from a URL.
- wget <URL>	        Another way to download files.
- ping <host>	        Test connectivity to a host.
- traceroute <host>	Show the route packets take to a host.
- netstat -tulnp	Show open ports.

#### Basic Network Information
ifconfig           # Show network interfaces (deprecated, use ip instead)
ip a               # Display IP addresses and interfaces
ip r               # Show routing table
hostname -I        # Show local IP address
whois <domain>     # Get WHOIS information of a domain
dig <domain>       # Get DNS records of a domain
nslookup <domain>  # Query a domain’s IP address
arp -a             # Show ARP table (IP-MAC mappings)
iwconfig           # Show wireless interface details (for Wi-Fi)

#### Network Scanning & Analysis
- nmap -sP 192.168.1.0/24  # Scan active devices in a subnet
- nmap -sV <IP>            # Scan open ports and detect service versions
- nmap -A <IP>             # Run aggressive scan (detect OS, services)
- tcpdump -i eth0          # Capture packets on interface eth0
- tcpdump -nn port 80      # Capture HTTP traffic
- wireshark                # Open Wireshark (GUI packet analyzer)
- netstat -tulnp           # Show all listening ports and associated processes
- ss -tulnp                # Faster alternative to netstat
- lsof -i :80              # List processes using port 80

#### Network Troubleshooting
- ping <host>              # Check if a host is reachable
- traceroute <host>        # Show the path packets take
- mtr <host>               # Real-time traceroute with stats
- curl -I <URL>            # Get HTTP headers of a URL
- wget --spider <URL>      # Check if a website is accessible
- telnet <IP> <port>       # Test if a port is open
- nc -zv <IP> <port>       # Another way to check if a port is open
- ethtool eth0             # Get information about Ethernet interfaces
- ip link set eth0 down    # Disable an interface
- ip link set eth0 up      # Enable an interface


# Week 5
The files are hosted on my personal [GT OneDrive](https://gtvault-my.sharepoint.com/:f:/g/personal/kmccartney7_gatech_edu/EoqdNuzsbdpNqJnwiRKvs4oBKoky1gC3vjHXWBD7KcMidw?e=4fOcrG) since nowhere else has >2GB for free. Download the files there.

## Steps (Linux or Mac)

- Make scripts executable: chmod +x run.sh connect.sh
- Make a directory for sharing files between the host and VM: mkdir share
- In the first terminal, type ./run.sh share/
- In the second terminal, type ./connect.sh


- You should now be logged into the VM. Type ls -la and you should see some files already there named setup_linux.sh, setup_mac.sh, and setup_windows.sh.
- If on Linux, run ./setup_linux.sh. If on Mac, run ./setup_mac.sh.
- It will prompt for your password. Enter networking.
- If nothing happens, then you are good. That setup script should've activated the share directory, so test it out by doing touch share/test.
- Now, on your host machine, navigate to the same directory you've been working out of (the one with the directory named share that we created in step 4). Look inside that share directory, and you should see a file named test. This is the same one we created in step 12, which means that the shared directory between the host and VM is working.
Everything is good to go. Keep the first terminal open (the one that says "Welcome to Grub!") in the background. This is running your VM in the background, while the second terminal is ssh'd into it.


## dnp-example


> Install basic tools we need to run the example
> sudo apt update
> sudo apt install git gcc g++ cmake -y

> Clone the repo and change directory into it
> git clone https://github.com/cps-vip/dnp3-example.git
> cd dnp3-example/default_example

> Create a build directory for CMake to place its files
> mkdir build
> cd build

>  Build the project
> make ..
> make

> From here, you will need to open another terminal through ssh. This means repeating steps 2, 6, 7, and 8 to get another terminal open.
>  In that newly connected terminal, run these commands:
> cd dnp3-example/default_example/build
> ./outstation_example TCP

> Now in the other terminal, run this:
> ./master_example TCP

> If you see a bunch of text on both terminals, then the example is working.
> Press Ctrl+c on both terminals to stop the example.

# cps-costimulation-env
# Week 6 - Guest Lecture
- Aerospace and defense Research team within GTRI
- Hardware Security in Power Grid(both physical and digital locks)
- Hardware - vulnerable due to being remote
- Digital is secured using cryptography
- Every code runs on hardware. side effect: timing, electromagnetic radiation, power consumption 

# Week 7

Worked on research paper this week. OWkred on section 4, pard 5 implementing DNP3 architecture
<img width="545" alt="image" src="https://github.com/user-attachments/assets/c0adef15-23f8-4f38-a057-2007071fa763" />
<img width="289" alt="image" src="https://github.com/user-attachments/assets/484c3ec8-34cb-406d-89a6-4f650d24c02b" />


# Week 8
Day of presentation 

# Week 9
Details about Task 3. There are actually a lot of subtasks for this one, but these are the main two:
Read handlers - whenever the master receives values from an outstation, the DNP3 library calls a function that you specify through a function pointer. These functions are called "callbacks." There are different functions for the different types of values the master receives (e.g., a binary value vs a string). More info: https://docs.stepfunc.io/dnp3/1.6.0/guide/docs/api/master/read_handler

The functions listed in the docs there still exist in all the examples (dnp3-example/c_api_example/dnp3-module/src/dnp3/master.c, dnp3-example/ctypes_example/src/master/master.c, and dnp3-example/default_example/master_example.c). 

Our goal is to be able to write the callback functions in Python, since we don't want to specify how the master actually behaves in C (since Python is easier for that). For example, we might write a function in Python that says "when I receive a new analog value representing the voltage, print it, and if it is >50 kV, tell the other outstations to shut off."

Controls - For that above example, how would we actually tell the other outstations to shut off? We need control functions. We want to be able to call the DNP3 library functions for sending commands/controls to outstations from Python. This should be pretty simple and mirrors Piper's task, which is simply exposing some methods to the Python code using the extension module API. More info: https://docs.stepfunc.io/dnp3/1.6.0/guide/docs/api/master/association/controls

#Week 10 
Still working on Task3 and completing DNP documentation

# Week 12 Guest Lecture
Lecute guest - Trevor M.Lewis
Cyber Network Operations 
Observed problems in Critical Infrastructure:
Why do attacks on Critical Infrsatructure exits? 
- Vulnerabilities --> sush as knows CVs, patched, zero days
- Architecture> Engineer Failires --> Inhelful Congiguration - Miscondfiguration 
_ Defense Failures -->  Technolgy Indeqaucies , technology Bypasses --> Secuirty Operations Failures




## Week 12 -13
 For task 3 I want to make it possible to write Python functions that act as callbacks when the device receives new data. Basically, I'm building the ability for the system to react in Python when something comes in from the field.

When a DNP3 device (like an outstation or master) receives a new value or command, it needs to know what to do. Right now, the code just logs it. But in the real world, it should actually act on that information.

In C, this is done using function pointers passed to the DNP3

<img width="1154" alt="image" src="https://github.com/user-attachments/assets/ca285ddd-8bae-45b9-802a-a8b562f37799" />

I’m handling the Master, I’m working with the read handler instead of the control handler.

My goal:
Let Python functions handle these events instead of C functions.

To do that, I need to:

Create C extension methods that allow Python to set callback functions.
These must be set before creating the Outstation or Master object (because the C struct is created during that process).
That means I’ll need to write a Python class that holds these handlers and pass it as a parameter to the Outstation/Master constructor.
So, I’ll be building this out for the Master side, using dnp3_read_handler_t.

Example functions that I’ll expose to Python:

handle_binary_input
handle_octet_string
handle_string_attr

## Week 15

Creating a Screen Recording of Launching QEMU to Access CPS-Cosimulation: A Demonstration for macOS Users

This screen recording serves as a visual demonstration of how to successfully launch QEMU on a macOS system in order to access the CPS-co-simulation environment. The goal is to verify and showcase that the simulation setup is fully operational on a Mac device, offering a practical reference for users who may be setting this up for the first time or encountering system-specific issues.

<img width="466" alt="image" src="https://github.com/user-attachments/assets/de5bdf20-32bf-4ecb-83a9-3698b889887b" />

## Week 16 

Working with MAria and Changmin for mo portion of my Final Paper






