document.addEventListener("DOMContentLoaded", function () {
  var form = document.querySelector("form");
  if (!form) {
    return;
  }

  // Konsep dasar JavaScript dari Modul 11.3 (variabel, array, object literal, fungsi)
  var daftarHobiDefault = ["Renang", "Bersepeda", "Memancing"];
  var infoPraktikum = {
    modul: "Modul 11",
    "mata-kuliah": "Pemrograman Berorientasi Objek",
    tema: "Editorial Minimalis Elegan"
  };

  function konversiJenjang(pendidikan) {
    var gelar;
    if (pendidikan === "D3") {
      gelar = "Ahli Madya";
    } else if (pendidikan === "S1") {
      gelar = "Sarjana";
    } else if (pendidikan === "S2") {
      gelar = "Master";
    } else if (pendidikan === "S3") {
      gelar = "Doktor";
    } else {
      gelar = "Tidak Diketahui";
    }
    return gelar;
  }

  var ringkasStatus = function (jumlahHobi) {
    return jumlahHobi > 0 ? jumlahHobi + " hobi dipilih" : "Belum ada hobi dipilih";
  };

  var resultBox = document.getElementById("formResultBox");
  if (!resultBox) {
    resultBox = document.createElement("div");
    resultBox.id = "formResultBox";
    resultBox.style.marginTop = "22px";
    resultBox.style.padding = "20px 22px";
    resultBox.style.borderRadius = "16px";
    resultBox.style.border = "1px solid #eaded9";
    resultBox.style.backgroundColor = "#fdf8f6";
    resultBox.style.borderLeft = "4px solid #8c3b52";
    resultBox.style.color = "#23191c";
    resultBox.style.display = "none";
    form.insertAdjacentElement("afterend", resultBox);
  }

  form.addEventListener("submit", function (event) {
    event.preventDefault();

    var namaEl = document.getElementById("nama_id");
    var passwordEl = document.getElementById("password_id");
    var emailEl = document.getElementById("email_id");
    var jenjangEl = document.getElementById("jp_id");
    var kritikEl = document.getElementById("kritik_saran");

    var nama = namaEl ? namaEl.value.trim() : "Praktikan";
    if (nama === "") {
      nama = "-";
    }

    var password = passwordEl ? passwordEl.value : "";
    var email = emailEl ? emailEl.value.trim() : "";
    var jenjang = jenjangEl ? jenjangEl.value : "";
    var kritikSaran = kritikEl ? kritikEl.value.trim() : "";
    if (kritikSaran === "") {
      kritikSaran = "-";
    }

    var jenisKelamin = "";
    var radioJk = document.getElementsByName("jk_input");
    for (var i = 0; i < radioJk.length; i++) {
      if (radioJk[i].checked === true) {
        jenisKelamin = radioJk[i].value;
      }
    }

    var hobiChecked = [];
    var kotakHobi = document.getElementsByName("hobi_input");
    for (var j = 0; j < kotakHobi.length; j++) {
      if (kotakHobi[j].checked === true) {
        hobiChecked.push(kotakHobi[j].value);
      }
    }

    if (email === "") {
      alert("Email wajib diisi ya!");
      if (emailEl) {
        emailEl.focus();
      }
      return;
    }

    if (password === "") {
      alert("Password wajib diisi ya!");
      if (passwordEl) {
        passwordEl.focus();
      }
      return;
    }

    if (jenisKelamin === "") {
      alert("Pilih jenis kelamin terlebih dahulu!");
      return;
    }

    if (jenjang === "") {
      alert("Pilih jenjang pendidikan terlebih dahulu!");
      if (jenjangEl) {
        jenjangEl.focus();
      }
      return;
    }

    var gelarLengkap = konversiJenjang(jenjang);
    var hobiText = hobiChecked.length > 0 ? hobiChecked.join(", ") : "Tidak dipilih";
    var statusHobi = ringkasStatus(hobiChecked.length);

    resultBox.style.display = "block";
    resultBox.innerHTML =
      '<div style="display:flex;align-items:center;justify-content:space-between;gap:8px;margin-bottom:12px;padding-bottom:8px;border-bottom:1px solid #eaded9;">' +
        '<h3 style="margin:0;color:#8c3b52;font-family:\'Playfair Display\',Georgia,serif;font-size:1.15rem;font-weight:600;">Data Pendaftaran Praktikan</h3>' +
        '<span style="font-size:0.72rem;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#b88c66;">Recorded</span>' +
      "</div>" +
      '<p style="margin:5px 0;"><strong>Nama:</strong> ' + escapeHtml(nama) + "</p>" +
      '<p style="margin:5px 0;"><strong>Email:</strong> ' + escapeHtml(email) + "</p>" +
      '<p style="margin:5px 0;"><strong>Jenis Kelamin:</strong> ' + escapeHtml(jenisKelamin) + "</p>" +
      '<p style="margin:5px 0;"><strong>Hobi:</strong> ' + escapeHtml(hobiText) + ' <span style="color:#68565b;font-size:0.86rem;">(' + escapeHtml(statusHobi) + ")</span></p>" +
      '<p style="margin:5px 0;"><strong>Jenjang Pendidikan:</strong> ' + escapeHtml(jenjang) + " &mdash; " + escapeHtml(gelarLengkap) + "</p>" +
      '<p style="margin:5px 0;"><strong>Kritik &amp; Saran:</strong> ' + escapeHtml(kritikSaran) + "</p>";

    console.log("Submit berhasil:", infoPraktikum["mata-kuliah"], "| Opsi hobi default:", daftarHobiDefault.length);
  });

  var cancelBtn = form.querySelector(".btn-cancel");
  if (cancelBtn) {
    cancelBtn.addEventListener("click", function () {
      form.reset();
      resultBox.style.display = "none";
      resultBox.innerHTML = "";
    });
  }

  function escapeHtml(text) {
    var div = document.createElement("div");
    div.textContent = text;
    return div.innerHTML;
  }
});