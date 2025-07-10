import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="player"
export default class extends Controller {
  connect() {
    console.log("Player controller connected (but not used yet)")
  }
}