Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690481;
	b=Afil+3Sd9dd3agh3uwvW/MJAfWqIE7B+p/4M0b7Nn9rdy8qSKA1aDcasu+5IeO+W+0xK
	 zNptEMEMKES6cft3iH1baYpP/Simv+ffGVZ+/7bywq9e4mfj6RVkbreMuhNAs7PgO/Uwy
	 ynKT6CILjQn7yBGaqYKmr0v6qhi5nkEfmW3+qotkh+NPIMJLTqG05rID1ESb99avlMyRS
	 Zx9odiOQf/ByEZ7ABTpK5aX7/RLvddRHPvv22CgUdclsPpl51TVisoUzFwRmvp7HV4lg7
	 RerGXNFOxhEJr0YJqZ/bjYPBIMq+9AD0KUZD06ALJuNZkknuijUtiZix6N3ZXW0T46Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jvghXJAZDF4f3FBzlzPQJOHN5VOcB+GZYKctaEnc0ko=;
	b=qrRQ2kqLSaQl1N9gl+Bf4me4H3kJD1ktC6SEKGXSqLxy58qHMykDblpTPwlyneUrXxgt
	 DJvpNNOHY/4KIH3597n5LWPydcA5weZu8+RQc+tmHNiU2jjXfrQ1Kla+xmQBt3+EzmxVY
	 FrhxU0yPa3Vvd6bd0jKZ+nqfwklfPqsfWhLX+7A/7qHsHdf94IOP1gMhmak0hC156vIbj
	 b1eConGf8DG/xbFAcZ3TcS/lb5gukL6hy/XeqIpQXsAK4T8hb62IJz/fTffMu0QO6vH3B
	 mY/ZSwTyODQse19qQ4qpuexyRz5Dgntv24dDSnL2NSYCebqejMmHzOPSynlueevSsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aRpyyLsP;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5325606A68C
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 04:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5325606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aRpyyLsP
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so3389662a12.2
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 20:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798690480; x=1799295280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvghXJAZDF4f3FBzlzPQJOHN5VOcB+GZYKctaEnc0ko=;
        b=aRpyyLsPNCqU31X/t0r8/2ui8J9IIFWNRTaYKKvJzWFc0TxTVej8zYrbwTJ/N+2tfC
         myx2Jb8JTLziuKCl3z9ysXlBhQ9gyac0nlGvhc25ypQfJ+oeZAGDVp7pprtloP/vNI1p
         7AV08COyxjl8b4QQduaGeHQPSOblCPBfeCJeQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690480; x=1799295280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvghXJAZDF4f3FBzlzPQJOHN5VOcB+GZYKctaEnc0ko=;
        b=PDvM/1jWdmF3kl95rD8xKn6ZfzsymcS+qhtDjfdkaoTphOGe9vu/up+ElOsqAJqc+R
         lmvv0w0wTpooZrYK4ZTFlR/6/n7PmnlDFpwg05NMI7U4hEtxedT8AK1lA5tZv6u6K5oJ
         HcLXu7QtkFfnxYVi/9PMfIrdIlSXdvkIVJonxRj4jtbGZUHbuaI72sYlAz3Ra6iYDN0E
         77pnUfs6aLrZf1YfWOxxPZN5pNNERKY+7z0tiC77gRd7EFNG/E99yB1WU6+as2GNAr6w
         pr5lbDLIKCKcJNzVyyqHpkgsAl6tnNAuQ5ZheKFKs3B0bOhWe5FPdnPwK+APeL7pJdzQ
         NQ4Q==
X-Forwarded-Encrypted: i=1; AL+hErGk+hXRg/GItCI46jJJkyTP0StNzPRl/6Ir207jLvl2JTZ/JwwkeK1Fc1BMrIEJZSTgs6wJUuhi0e5uZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkMGN6Y+TCPZQQVHMhhW6jwBfakZr76cuDszeCZpRGp32dOAAr
	P+eac0O3LHrBElgvUk170EX+o+B6k6S0c+WOVeClYhFxesW56J7827HJJG6KNliiVQ==
X-Gm-Gg: AZFdTZfmoW0tB2C43DgqHzFSkNwdCEV9B4PIIO9fJiD1zI5Xsr8YyVkL3+kkKHsQyNC
	cbtSi4oEQZU2Ddm/3C0OtkOE5o5HnsibJaax6n9Qbv9sV0dmiPJBThCGDT/W/5Gj31gIzuXYKAA
	zzdD0ogqMtPYaKJZsewXnOk04v1+RlxFkZV+op0gBlybe7JbyTEtEjyyk97wT4baMduP0d/J4FI
	h7Q2NgmHy/P+Sg654V9tFqcWXhm9fZCpNKpj5sCvPvT1IBgC8RXyrgirscnfA5Ird7HpomK+k2Y
	/h8n4x68qYEYCQWxF5X4JSSskngD9yFumKZwRlG++yCK3RbTj8n9Vw+FUoscLz/cjOBhD/C0eIc
	NtOnEYyZlL8wZj7e8zGrZlz4yvqXhZE6UQdGXvyyH++tFpe4Slo02FXZTVw4tRQx6aZool0FA+c
	/5bi9Bii/ZumTLwOAjmUTxmlFpmVM/Eu0fCYwIR2UbKTlTd6XeuQrQywGjT+J4n64k5nQSrJxa3
	WIp5yB5dcusTdgjdr2IZapEskO+w5umooPUcgOfrQoCrrkDUUcbYhXGugHSo++suxtFygJ6lOXD
	FOYUGy7fCXQSPImmFgfyrCKM3O5OmWjA4c2h9WKcnlQa0r6pf4LzuzV0qBAGD/GO9ykuytMFeJZ
	dpRw3r8hovuO2FC3wKFvKxKNyag==
X-Received: by 2002:a17:90b:3c83:b0:3b9:7033:7df1 with SMTP id 98e67ed59e1d1-3bbbb7d8e60mr20615816a91.57.1798690480019;
        Wed, 30 Dec 2026 20:14:40 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:6a86:ed2b:f73c:f60])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3bbd176597dsm44744591a91.11.2026.12.30.20.14.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 20:14:39 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Lin Tzu Yang <rongh7426@gmail.com>
Subject: [PATCH 0/2] ASoC: hdmi-codec: Fix jack UAF on rebind and jack status race
Date: Thu, 31 Dec 2026 12:13:17 +0800
Message-ID: <20261231041320.615640-1-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi everyone,

This short series fixes two issues with HDMI jack handling in hdmi-codec:

- Patch 1 clears hcp->jack in hdmi_remove() after unhooking plugged_cb,
  fixing a use-after-free kernel oops when a sound card is unbound, the
  HDMI plug state changes, and the sound card is rebound before
  dai_link->init() updates hcp->jack.
- Patch 2 adds a dedicated mutex (jack_lock) to serialize hcp->jack and
  hcp->jack_status accesses across plugged_cb(), hdmi_codec_set_jack(),
  and hdmi_remove().

Patch 1 was reproduced before the fix and verified with KASAN on an
MT8173 Hana Chromebook (mtk-rt5650 / mtk_hdmi) across sound card
unbind/rebind and HDMI plug/unplug cycles. Patch 2's race was found by
code inspection and not directly reproduced, while the combined series
was compile-tested (arm64, LLVM=1 W=1) and runtime-tested on the same
Hana hardware with KASAN enabled.

Note for stable backports: Patch 2 uses guard(mutex) / scoped_guard()
from <linux/cleanup.h>, so branches <= v6.1 will need plain
mutex_lock() / mutex_unlock() instead.

This series and cover letter were drafted with an AI coding assistant
(Antigravity).

Thanks
ChenYu

Chen-Yu Tsai (2):
  ASoC: hdmi-codec: Clear jack on component remove
  ASoC: hdmi-codec: Serialize jack and jack_status updates

 sound/soc/codecs/hdmi-codec.c | 9 +++++++++
 1 file changed, 9 insertions(+)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0.rc2.307.g244b56dba8-goog

