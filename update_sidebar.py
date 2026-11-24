#!/usr/bin/env python3
import os


def generate_sidebar():
    """
    Generates a _Sidebar.md file based on the wiki's file structure.
    """
    wiki_root = os.path.dirname(os.path.abspath(__file__))
    sidebar_path = os.path.join(wiki_root, "_Sidebar.md")

    # Files to ignore in the root directory
    ignored_files = {"_Sidebar.md", "Home.md"}

    # Header
    content = [
        "# [[Home]]",
    ]

    # Add other root-level markdown files
    root_files = sorted(
        [
            f
            for f in os.listdir(wiki_root)
            if f.endswith(".md") and f not in ignored_files
        ]
    )
    for f in root_files:
        name = f[:-3]
        display_name = name.replace("-", " ").replace("_", " ")
        content.append(f"- [[{display_name}|{name}]]")

    content.append("")

    # Helper to add directory sections
    def add_directory_section(dir_name, title, expanded=False):
        dir_path = os.path.join(wiki_root, dir_name)
        if not os.path.isdir(dir_path):
            return

        files = sorted([f for f in os.listdir(dir_path) if f.endswith(".md")])
        if not files:
            return

        open_attr = " open" if expanded else ""
        content.append(f"<details{open_attr}>")
        content.append(f"<summary><b>{title}</b></summary>")
        content.append("")
        for f in files:
            name = f[:-3]
            # Handle potential double dots or other weirdness
            clean_name = name.rstrip(".")
            display_name = clean_name.replace("-", " ").replace("_", " ")
            content.append(f"  - [[{display_name}|{name}]]")
        content.append("</details>")
        content.append("")

    # Add specific directory sections
    add_directory_section("active", "Active Notebooks", expanded=True)
    add_directory_section("archive", "Archive", expanded=False)
    add_directory_section("tutorials", "Tutorials", expanded=False)

    # Write to _Sidebar.md
    with open(sidebar_path, "w") as f:
        f.write("\n".join(content).strip() + "\n")

    print(f"Successfully updated {sidebar_path}")


if __name__ == "__main__":
    generate_sidebar()
