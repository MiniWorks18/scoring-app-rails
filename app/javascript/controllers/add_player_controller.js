import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="add-player"
export default class extends Controller {
  static targets = ["nameField"]

  connect() {
    console.log("🎉 Add player controller connected!")
    console.log("Controller element:", this.element)
    
    // Let's inspect the auto-generated target properties
    console.log("nameFieldTarget exists?", this.hasNameFieldTarget)
    console.log("nameFieldTarget element:", this.nameFieldTarget)
    console.log("nameFieldTargets array:", this.nameFieldTargets)
    
    // Add a visible indicator that Stimulus is working
    this.element.style.border = "2px solid green"
    setTimeout(() => {
      this.element.style.border = ""
    }, 2000)
  }

  // This method will be called when the name field changes
  nameChanged() {
    const name = this.nameFieldTarget.value
    console.log("🔤 Name changed to:", name)
    
    // Simple example: automatically capitalize the first letter
    if (name.length > 0) {
      const capitalizedName = name.charAt(0).toUpperCase() + name.slice(1).toLowerCase()
      if (name !== capitalizedName) {
        this.nameFieldTarget.value = capitalizedName
      }
    }
  }
}
