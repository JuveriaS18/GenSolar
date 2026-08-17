

function showAll(){
    let projects = document.querySelectorAll(".project");

    projects.forEach(function(item){
        item.style.display = "block";
    });
}

function residential(){
    let projects = document.querySelectorAll(".project");

    projects.forEach(function(item){
        if(item.classList.contains("res")){
            item.style.display = "block";
        } else {
            item.style.display = "none";
        }
    });
}

function commercial(){
    let projects = document.querySelectorAll(".project");

    projects.forEach(function(item){
        if(item.classList.contains("com")){
            item.style.display = "block";
        } else {
            item.style.display = "none";
        }
    });
}

function industrial(){
    let projects = document.querySelectorAll(".project");

    projects.forEach(function(item){
        if(item.classList.contains("ind")){
            item.style.display = "block";
        } else {
            item.style.display = "none";
        }
    });
}

/*pricing page */
function calc(){
    // get input value
    let bill = document.querySelector(".save").value;

    // check empty
    if(bill === ""){
        document.querySelector(".ans").innerHTML = alert("Please enter your bill amount");
        return;
    }

    // convert to number
    bill = parseFloat(bill);

    // calculate 75% saving
    let saving = bill * 0.75;

    // remaining bill after solar
    let remaining = bill - saving;

    // display result
    document.querySelector(".ans").innerHTML = 
        `<h4>Rs.${saving.toFixed(2)}</h4>
         <h3>You Save: Rs.${remaining.toFixed(2)}</h3>`;
}

function toggleMode(){
    document.body.classList.toggle("dark-mode");

    let btn = document.querySelector(".btn-dark");

    if(document.body.classList.contains("dark-mode")){
        btn.innerHTML = "☀";
    } else {
        btn.innerHTML = "🌙";
    }
}

function toggleChat(){
    let box = document.getElementById("chatBox");

    if(box.style.display === "block"){
        box.style.display = "none";
    } else {
        box.style.display = "block";
    }
}

const counters = document.querySelectorAll(".counter");

let started = false;

function startCounting() {
    counters.forEach(counter => {
        const target = +counter.getAttribute("data-target");
        let count = 0;

        const increment = target / 100;

        function updateCount() {
            if (count < target) {
                count += increment;
                counter.innerText = Math.ceil(count);
                setTimeout(updateCount, 10);
            } else {
                counter.innerText = target;
            }
        }

        updateCount();
    });
}

// run on scroll
window.addEventListener("scroll", function () {
    const section = document.getElementById("counts");
    const sectionTop = section.offsetTop;
    const screenHeight = window.innerHeight;

    if (!started && window.scrollY > sectionTop - screenHeight) {
        startCounting();
        started = true;
    }
});

/**function sendMessage(){
    let input = document.getElementById("userInput");
    let message = input.value.toLowerCase();

    if(message === "") return;

    let chatBody = document.getElementById("chatBody");

    // user message
    chatBody.innerHTML += "<p><strong>You:</strong> " + message + "</p>";

    let reply = "";

    // 🔥 keyword-based replies
    if(message.includes("price") || message.includes("cost")){
        reply = "Our pricing depends on your requirements. Please contact us for a quote!";
    }
    else if(message.includes("service")){
        reply = "We provide residential, commercial, and industrial solar solutions.";
    }
    else if(message.includes("contact")){
        reply = "You can contact us at +91 1234567890 or through our contact form.";
    }
    else if(message.includes("location") || message.includes("address")){
        reply = "We are located at RK Complex, Bharuch, Gujarat.";
    }
    else if(message.includes("hello") || message.includes("hi")){
        reply = "Hello! How can I assist you today?";
    }
    else{
        reply = "Sorry, I didn't understand. Please contact our team for more help.";
    }

    // bot reply
    chatBody.innerHTML += "<p><strong>Bot:</strong> " + reply + "</p>";

    input.value = "";
}*/

let input = document.getElementById("userInput");

input.addEventListener("keydown", function(event){
    if(event.key === "Enter"){
        event.preventDefault();
        sendMessage();
    }
});

async function sendMessage(){
    let input = document.getElementById("userInput");
    let message = input.value;

    if(message === "") return;

    let chatBody = document.getElementById("chatBody");

    // show user message
    chatBody.innerHTML += `<p><strong>You:</strong> ${message}</p>`;
    /*chatBody.innerHTML += `<div class="message user">${message}</div>`;*/

    input.value = "";

    let msg = message.toLowerCase();
    let reply = "";

    // STEP 1: Keyword replies
    if(msg.includes("price") || msg.includes("cost")){
        reply = "Our pricing depends on your requirements. Please contact us for details.";
    }
    else if(msg.includes("service")){
        reply = "We provide residential, commercial, and industrial solar solutions.";
    }
    else if(msg.includes("contact")){
        reply = "You can contact us at +91 1234567890.";
    }
    else if(msg.includes("location")){
        reply = "We are located at RK Complex, Bharuch, Gujarat.";
    }
    else if(msg.includes("hello") || msg.includes("hi")){
        reply = "Hello! How can I assist you today?";
    }

    // STEP 2: Keyword reply
    if(reply !== ""){
        chatBody.innerHTML += `<p><strong>Solara:</strong> ${reply}</p>`;
    }
    //Step 3 :AI Fallback
    else {
        chatBody.innerHTML += `<p id="loading"><strong>Solara:</strong> Typing...</p>`;

        try {
            let response = await fetch("chatbot1.aspx?message=" + encodeURIComponent(message));

            let data = await response.json();

            document.getElementById("loading").remove();

            let aiReply = "Sorry, something went wrong.";

            if (data.candidates && data.candidates.length > 0) {
                aiReply = data.candidates[0].content.parts[0].text;
            }



            chatBody.innerHTML += `<p><strong>Solara:</strong> ${aiReply}</p>`;

        } catch (error) {
            document.getElementById("loading").remove();
            chatBody.innerHTML += `<p><strong>Solara:</strong> Error connecting to AI.</p>`;
        }
    }
    // auto scroll
    chatBody.scrollTop = chatBody.scrollHeight;
}