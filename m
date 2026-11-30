Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001621;
	b=i0kMzCaU9nS8jRcL914Id6nZx+rWNwidR8NLGZztW4bpCiasXPPC4vvq1uS79yc5iyqr
	 Y43hzWL4kwCSb4leoJWHzJlU69NF/JRW6Lo5INFDuza0hpgn5NamWgq/C0/DWYrzUrJm8
	 4ZTKrLIwhqh0yxOM3+psUF83SXkbf2FnJMK7knWbVs4hcYxw1I/UDlC9QMGk/WeVQ6tQJ
	 ClWZC8BAhnaDppc3Tt56ZA0dcSdTDlZrvEzeUH+/hrXfeCfgQ5G0IAaWmG6AwvtLJL+wl
	 MQ58xQkaCbjgTJeBTuvdm2J2/G4oSeiGXPIToiy0B3p8WHrtZf/UxKnvBvqe0xnOjbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
	b=NroXYoMSNwEK08Q7njVzZpF9GBukPL1Fuu0GHqMjGybHfhLkKGUNov42rY6FvwbnCpFA
	 HR26+tQUZcY/zBcQcUiL7xGZSWJBUjqyj8zEHeZRiBUuZqFPzAFkttYS7FJQw4thYB21i
	 +OxR0hwUw5iPvEM74hZRlJzPJ9Q6sgfJDqSmou4spm7+G1HlhVgfhnvtmvEhEzhrdk4W9
	 vZe+DtYY+7lIv1XbYQo79Kj/e0sYI+DGD1OAw/n485lxH9dz7Ze7aTktTXIFWHW8JkBbm
	 CuteClU69mCDcNJIyfmnIBiiSxgR3okX2sSx6h0ZL7sjWIWkau3GgzIXzj1ZRru5/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwhdiAYs;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BEB606A335
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 01:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BEB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwhdiAYs
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so93607575e9.2
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 17:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001620; x=1796606420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
        b=CwhdiAYs1eTIMat5X/FjL44/du7HxuxMrnNnX6kiaQ2SH0l3HqBBMR9fy8QFcKM/VX
         wC2fGlK09HCnTGHrQbUTvaO2WGb33FWEJT/IgHO81rzGpIFkBQJQM2tqSJSxDNOLwK0j
         Et8FI0gmvhC83WPkizTinO/5by+Bj1kb6cn4mD9WHX03qDsqa/ZwP92r+6UeQx1kCdca
         451qJf2GAlQeIF1hUm1d33MgmR6OlHz3H59qtndRQyt9lqFaDM4cyGgjsjmhNvJriA5K
         rQZgnJQBYKYiJmbLCTNx1hg/gL4JIjt5FvLjowIbjBqTb+Efr3SMTdSAGy319YbQlMyy
         b3GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001620; x=1796606420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
        b=Kk6ISg39TrxD9AAYlVpnPCodxGPjtrREDg0T6l5ync0m4QLyu0qLHR9970GemYecaW
         uD2PrLmfzVZnD75Tjdmj8tSYzD4zq2tEGJJxYGzAf7fmh1ATGOAREUEOG/D9npm809Tb
         Clgo66rnCddWEqRaPf6CaaVDx8/kuS4y1IdqCXBufqFjseXPx4QfBATsClKZz6Pw6MU+
         OKxxnMVH4HGcGf4YWpDKNHVHKUPW8qlocyHiihXGNUulS371swdpLXDU7WscggJQYQQU
         jTrvOah5Jh3eQguk5tFTcp63AbJuR8V7ir3WKMPgB6qrRjXsNG6rs15R+vn1RaYnILJa
         jk1g==
X-Forwarded-Encrypted: i=1; AL+hErEA++w9xrxuCHdV6IXIAH1PwOFxw4ljzD5gp531raUMkEHBcnYZ6z96d+WQfJboIjXzvkHEDQxkJAjfOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+TgFTuT+Nap3qCCjkuK4SfrVI/wjNC/hSGQAwbn+uwySFEXx6u
	h9m1HSLd+NDqzG6RaQ2GaGajWekHaOYjzbG4/0W45Uj2buFVzu/iqZw+91VO2T8=
X-Gm-Gg: AZFdTZeyfZexcfj1BvHgBDcQR1PzgjmwXeFM8MqiYEleEWUxgq8rRRp2JBrKLC/Mb7y
	A7Wn05Xnqe1G2sifHAtzJLlFF9Xq4/DwJ9AHVUPWR5lJNGNgYauuNsYoEDJMSNY2ItSGYw8sJpi
	H5yFXKnL18pVANFGz0mSSZVR57wLgq3UKitfBPUzwJNpZn3gtwlQkrZtWAv4ecTOH4wntFv9Vlb
	Kyh1Q192g0A2I+5iOTpSIAs0XCulX8a4q9kyl7okULrTcq6CHlk7e24XROOv8yKP4as093C5c4b
	JETSQ+wAI52bkHqJ8FtI2Nch9tcXHF5TqrPhGxNWBBMD+QGgX1iuYN7CfHYGjCbx7kWh7mKd2Lf
	E51AyTsl6EUVZcfqexGztdwFfHETy6o75hqxYfaJpPpBPGPaQLR/wWvgvmN4ftGyHSlvEv4wzhR
	YZ55bqZkcFjFjZcHuhMgLNaKHozk6fwH6KDrPKbaV/oxNP0Sjne+ZgvkrKURRkBtwcEri/jCfc0
	Dk/wo87emLq9O53epgrrB/U9ZFpiLZZpvGK47uiGUQ93zSl2eet40k8nw4s0Ow9UpoAQJr5ReVD
	m47DGNvK5BTGOPAuHedEKpHPhqDIH1FbwOOoqN8UtsmAc30e31VbDvBPy55ihJGYglSu11BVDNw
	=
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr690728235e9.7.1796001619675;
        Sun, 29 Nov 2026 17:20:19 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/3] ASoC: qcom: sc8280xp: decouple Arduino Monza config from qcom,qcs8275-sndcard
Date: Mon, 30 Nov 2026 02:20:11 +0100
Message-Id: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for
qcs8275") attached Arduino VENTUNO Q (Monza) MAX98090 widgets, pin
switches, DAI format, and 256*fs codec sysclk setup directly to
qcs8275_priv_data, which backs the generic "qcom,qcs8275-sndcard"
compatible already shared by Monaco EVK, Monaco AC EVK, and other QCS8275
carrier boards.

On non-Monza QCS8275 boards this causes multiple regressions:
- Replaces sc8280xp_dapm_widgets with max98090_dapm_widgets and adds
  max98090_controls, exposing six nonexistent MAX98090 pin switches on
  Monaco EVK / Monaco AC EVK, colliding with max98357a's "Speaker" DAPM
  widget, and dropping the "DP0 Jack".."DP7 Jack" widgets.
- Forces codec_sysclk_set (256 * rate on MI2S, bitclock rate on TDM) and
  codec_dai_fmt (I2S | NB_NF | BC_FC) onto every QCS8275 board's codecs,
  breaking codecs clocked from a different MCLK rate or DAI format.

Fix this by introducing a dedicated "arduino,monza-sndcard" compatible:
- Patch 1 documents "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as
  fallback in qcom,sm8250.yaml.
- Patch 2 moves the MAX98090 configuration to monza_priv_data, restores
  qcs8275_priv_data to clean generic QCS8275 defaults, and falls back to
  monza_priv_data when matching "qcom,qcs8275-sndcard" on an
  "arduino,monza" machine so existing DTBs continue working.
- Patch 3 updates monaco-arduino-monza.dts to use "arduino,monza-sndcard"
  with "qcom,qcs8275-sndcard" as fallback (merge-order-independent across
  the ASoC and Qualcomm DT trees).

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (3):
  ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
  ASoC: qcom: sc8280xp: move Arduino Monza config out of
    qcs8275_priv_data
  arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard
    compatible

 .../bindings/sound/qcom,sm8250.yaml           |  3 ++
 .../boot/dts/qcom/monaco-arduino-monza.dts    |  2 +-
 sound/soc/qcom/sc8280xp.c                     | 34 +++++++++++++++----
 3 files changed, 32 insertions(+), 7 deletions(-)

-- 
2.34.1

