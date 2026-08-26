let caminhadas = JSON.parse(localStorage.getItem("caminhadas")) || [];

const formulario = document.getElementById("formulario");
const formCaminhada = document.getElementById("formCaminhada");
const listaCaminhadas = document.getElementById("listaCaminhadas");
const btnAdicionar = document.getElementById("btnAdicionar");
const grafico = document.getElementById("graficoCaminhadas");

btnAdicionar.addEventListener("click", function () {
    if (formulario.style.display === "block") {
        formulario.style.display = "none";
    } else {
        formulario.style.display = "block";
    }
});

formCaminhada.addEventListener("submit", function (event) {
    event.preventDefault();

    const data = document.getElementById("data").value;
    const partida = document.getElementById("partida").value;
    const chegada = document.getElementById("chegada").value;
    const distancia = Number(document.getElementById("distancia").value);
    const peso = Number(document.getElementById("peso").value);

    const calorias = 0.7 * peso * distancia;

    const caminhada = {
        data: data,
        partida: partida,
        chegada: chegada,
        distancia_em_km: distancia,
        peso_atual_kg: peso,
        calorias: calorias
    };

    caminhadas.push(caminhada);

    salvarCaminhadas();
    listarCaminhadas();

    formCaminhada.reset();
    formulario.style.display = "none";
});

function salvarCaminhadas() {
    localStorage.setItem("caminhadas", JSON.stringify(caminhadas));
}

function listarCaminhadas() {
    listaCaminhadas.innerHTML = "";

    if (caminhadas.length === 0) {
        listaCaminhadas.innerHTML = "<p>Nenhuma caminhada cadastrada.</p>";
        desenharGrafico();
        return;
    }

    caminhadas.forEach(function (caminhada, indice) {
        const div = document.createElement("div");

        div.className = "caminhada";

        div.innerHTML = `
            <div class="informacoes">
                <h3>${caminhada.partida} → ${caminhada.chegada}</h3>
                <p>Data: ${formatarData(caminhada.data)}</p>
                <p>Distância: ${caminhada.distancia_em_km.toFixed(2)} km</p>
                <p>Peso: ${caminhada.peso_atual_kg.toFixed(1)} kg</p>
                <p>Calorias: ${caminhada.calorias.toFixed(1)} kcal</p>
            </div>

            <button class="btnExcluir" onclick="excluirCaminhada(${indice})">
                Excluir
            </button>
        `;

        listaCaminhadas.appendChild(div);
    });

    desenharGrafico();
}

function excluirCaminhada(indice) {
    caminhadas.splice(indice, 1);

    salvarCaminhadas();
    listarCaminhadas();
}

function formatarData(data) {
    if (!data) {
        return "";
    }

    const partes = data.split("-");

    return `${partes[2]}/${partes[1]}/${partes[0]}`;
}

function desenharGrafico() {
    const contexto = grafico.getContext("2d");

    contexto.clearRect(
        0,
        0,
        grafico.width,
        grafico.height
    );

    if (caminhadas.length === 0) {
        return;
    }

    grafico.width = grafico.clientWidth;
    grafico.height = 350;

    const largura = grafico.width;
    const altura = grafico.height;

    const margem = 50;

    const maiorValor = Math.max(
        ...caminhadas.map(function (caminhada) {
            return caminhada.calorias;
        })
    );

    const larguraBarra =
        (largura - margem * 2) / caminhadas.length - 20;

    caminhadas.forEach(function (caminhada, indice) {

        const alturaBarra =
            (caminhada.calorias / maiorValor) *
            (altura - margem * 2);

        const x =
            margem +
            indice * (larguraBarra + 20);

        const y =
            altura -
            margem -
            alturaBarra;

        contexto.fillStyle = "#222";

        contexto.fillRect(
            x,
            y,
            larguraBarra,
            alturaBarra
        );

        contexto.fillStyle = "#222";

        contexto.font = "12px Arial";

        contexto.textAlign = "center";

        contexto.fillText(
            caminhada.calorias.toFixed(0) + " kcal",
            x + larguraBarra / 2,
            y - 8
        );

        contexto.fillText(
            caminhada.partida,
            x + larguraBarra / 2,
            altura - margem + 18
        );
    });

    contexto.beginPath();

    contexto.moveTo(margem, margem);

    contexto.lineTo(
        margem,
        altura - margem
    );

    contexto.lineTo(
        largura - margem,
        altura - margem
    );

    contexto.strokeStyle = "#222";

    contexto.stroke();
}

listarCaminhadas();

window.addEventListener("resize", function () {
    desenharGrafico();
});