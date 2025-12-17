#!/bin/bash

# Create a directory to store the generated documentation
mkdir -p component_docs

# Loop through each component directory
for component in components/*; do
  if [ -d "$component" ]; then
    component_name=$(basename "$component")

    # Start with the component name as a title
    echo "# $component_name" > "component_docs/$component_name.md"

    # Append the API documentation from index.md
    if [ -f "$component/index.md" ]; then
      cat "$component/index.md" >> "component_docs/$component_name.md"
    fi

    # Append the demo examples
    if [ -d "$component/demo" ]; then
      echo "\n## 示例\n" >> "component_docs/$component_name.md"
      for demo_file in "$component/demo"/*.md; do
        if [ -f "$demo_file" ]; then
          echo "\n### $(basename "$demo_file" .md)\n" >> "component_docs/$component_name.md"
          cat "$demo_file" >> "component_docs/$component_name.md"
        fi
      done
    fi
  fi
done

# Combine all component markdown files into a single file
cat component_docs/*.md > all-components.md

# Remove the temporary directory
rm -rf component_docs
