Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452778;
	b=jHp4KZTCws7thzdON2EHMt0q9N7AgkCn0ICDD6gI5mMYRVTFo4MTVY5XPIoRsr2032zx
	 OfbBKMhQTnmtoaIngnqkYcUmrZwCpN4scKpX8DlbHdWGmzm4ixGApNVb4sa46impOTOCE
	 Zo0cJsZE2MxJz0gGa3c6Jfo4n2CTJb6Alw+r0+hbeeS26qc9tFIyGYavl0veQ9C0+BBaf
	 MPV1tfyM78TdPvecu6RNsGPsHqmMOI1PdPIHNaFw4bTFsfwCvTq9ih4Lt/luSqzjBui3V
	 vGLaSiivJiDWmUvFowcUROvStdV6VnVZNAGOm36sc+eNIlpo5mdhq4cX8GuX9qP20FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
	b=sOCg5iT9EIvNVUZn/wLjHwJ7MMw5jtc/a9m/dTIreKni5PMlmDt/MLtwY53qJBC8yLaa
	 MRfrAJnf0s7vpBgrVEJdtISyX4vUGtcyUDmE2ayAqco1RebuV3ftEXboDWpRxulUFVF2y
	 9B9TyTTSihO80fkH5yRAYMTBntMHeZ4x85PMh+aV39Oe3ftA+va0AdifRXvuGEpC/Dgrr
	 S4YaCPKjiWSMMBelEgTW2ruro6FsXxot1CUe62M9EsVrgdPNTAfIYWoSbUfmmwXnR9AqG
	 ojQXHbCBEW25HY8Cq2oxJtdvhKRCpXGxpPATWzjD2RQqMD71D8PGC2SKE1COaPCDu2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrLM8ybO;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1790F606A33D
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1790F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrLM8ybO
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so2354212eec.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452776; x=1797057576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
        b=lrLM8ybOsjv0oQSHx0pfC3N7DlhTH7T4rvEORKO+1d3o+3KD+g990czoeSQSrgV6UZ
         yOS76EcoeT/RfZeCpD7AdUQP3rKY57ZHp9kflNyd6f/OLmMUMRO4czPgjkiBv0L11wSo
         elLAewYDBnlG3plyXRjtp2JlAtxc/ZJIEDSeJAjgzZLkdGCS1Wa2MpZEibweKPlIusq7
         sV+R9l99JzyWi3B1dPZMKgG9wzetLWPIBSfxJnghZPvsGk5d92XqNCE0UCOqziPa4hgT
         hDsHqAbs5EZyOhuQwSoMGfqwdd4K5BHYoKV70fKGUCRYotDxd84Di1VlwSC+zizVsxbE
         qyxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452776; x=1797057576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
        b=AMcdhFk4iJJVnGJjADXdU1L7L4iQG894q+lghlKlevFaIxSWhZ1h8ynF/YXuBRL1e4
         Wr3irhsmApRIzSpkER8i6Es4vlkDWsmCruoiUfXQaN9zMefzMUhj/Hj/5ExHjyTdcBmG
         YhtMO8IpHT/uFdangC1wURkOkVEDAveMUSzKqGrQuEIvm1di1lC7QgYxxgVmewuwQ/57
         /ByCS/tOGeLX0S5GYWWCdnR32qpZf/UtAe/4kJ+Ck68qxhXNdPg5WINgCsb3GwoLpObQ
         VY0TxUoh/athUd1+dUmGulL+ZHlrVPjEzcFcbBIAQJbzrFS4PpgOpq1EZCnanZtDKrT8
         /HVg==
X-Forwarded-Encrypted: i=1; AL+hErHujRHpH8r634AcNZMNvJfiSKteLNai6SoQMrpCdLIaZJxOBAekBmwZtV+pPvY9DTq8CpaDEJ7FGh3Obw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkyfI7K3vm8zrX9ue2XUN8K5UoDpM1XfvScpj19SdV2SRf1mex
	zc31U7QJSzQHoI7akeY0KoDFCYfN0JKWxz+OX1kbZK3d+NhYNYTJVu+q
X-Gm-Gg: AZFdTZfuPUgKEuhrhDubX+SW8YD+JoHGiCJYI91to06S9PUMGGZUV7ZTpWcgtr8XwTT
	ZbROxtz55rGZ6CWFQesQOPemON97jyx0jCzVYNti/1/JJrCtVTbk6OMqYJkObfe8yBlQVsC+q0D
	hjSYskQtgJJH9JsktCUDAVsW4OPi4smpcTmuFzLncukSSA5jdBBOIR4+sKkJSu8F0SdG6VyIW/F
	1Rnv6e+GdzWRWAM5Aizz2gFuh304vSmE63uPw1ELJBfwoZruYhBUFMZLRX6Z6TiY1j+V7ofI3V5
	eF5Lk2WBFSg6bDNjun/n3hBxv5yj8mzOrcSO7Tm0nsdKGDa8hYTZYMAclMLPh7SHvVIqB/tDiCe
	M7M2NO+/t3m9lMUzvp6US6WaCqqkRA2kuKCLzLy2etsBKcujuIKtmiIPl6FNDATzXTCcj25RnEA
	bH/rRCY9/zQpspAepT8NeiKTkn3por397wquNixRWcqBBpV8gOzwXUctkUQ7H80i22OYbZsJ+D2
	tWCAWjY5GeEXqE30MdXYTs6HB4QJYyBEZgbvsjr6nzGebBfYSHoVAWicX8uCQXrUVUUMZXEUkAx
	zFMvdPUIo3btCK8SdHUy//en1kuvYgRii62Qkb7qwMmiql+Tdp2B0mn/FE4ZJr1K7l2VJX1+0az
	Cll3D1Z3Qzr3z3jTQZw==
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr4625160eec.34.1796452776219;
        Fri, 04 Dec 2026 22:39:36 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:35 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:40 -0800
Subject: [PATCH 12/12] pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-pinctrl-fwnode-fix-v1-12-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

ep93xx_pmx_probe() calls device_set_node() to copy the parent device's
firmware node onto the auxiliary device so
get_pinctrl_dev_from_fwnode() can match it.

Drop device_set_node() and supply the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
auxiliary device during probe.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-ep93xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ep93xx.c b/drivers/pinctrl/pinctrl-ep93xx.c
index b357aa2c138e..d21ae47bc857 100644
--- a/drivers/pinctrl/pinctrl-ep93xx.c
+++ b/drivers/pinctrl/pinctrl-ep93xx.c
@@ -1401,8 +1401,8 @@ static int ep93xx_pmx_probe(struct auxiliary_device *adev,
 		return dev_err_probe(dev, -EINVAL, "unknown pin control model: %u\n", pmx->model);
 	}
 
-	/* using parent of_node to match in get_pinctrl_dev_from_of_node() */
-	device_set_node(dev, dev_fwnode(adev->dev.parent));
+	/* Use parent fwnode to match in get_pinctrl_dev_from_fwnode() */
+	ep93xx_pmx_desc.fwnode = dev_fwnode(dev->parent);
 	pmx->pctl = devm_pinctrl_register(dev, &ep93xx_pmx_desc, pmx);
 	if (IS_ERR(pmx->pctl))
 		return dev_err_probe(dev, PTR_ERR(pmx->pctl), "could not register pinmux driver\n");

-- 
2.56.1.987.g2ec0ab4260-goog

