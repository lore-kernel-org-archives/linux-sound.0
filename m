Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728531;
	b=kpOfr3ptLZqm8ucP1s5GiLXXkQmsyCadO3di8hdh25uospXwxEibja2n5RaKTlkCv4B5
	 QdjabQDoV/qAk2L6Twp3bSXXhr/RcguFHBAQqrbgyNqX3NJwuvGvKstQrlfg1oSOVYa/0
	 cn0Dz8cuEsdoyd7a7o9ycHdbCx/uCmRtAiBI5yQhcO5ETTUTK6uxH8+spLeFd9JiARmtl
	 zF+3IerlJM7cfsPkf5YNuek2WZZ/L5NZu9MHi+lzXP/8iWPBvSJWQZQ5fMgjUVLSgwtNJ
	 XArLJdMoUqgi75oI5WRDgQzdI5sMVF33ejTCe2BAb6JNGR/qgItrD0DCYBRq711gwOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YtwzQ9XHsMVUwRDqyAgeVMBQP0hjXbuSPUM/X93MQwY=;
	b=x7AJAfbnwbyPe7Gnyo10D8cHEW3LkoP9pnnns2ACDHXrSykBIa9Li7azEuAwntJRyE/k
	 wnFCliqvQwtWRV6jtx4j71TWdiqr2D/gGn3GCPV5+QLsbfU5cudwIoHJ3XU2RGEZR3pcJ
	 uFQapxv3iZTREaSGjPCTKvotMOcVJqAbg7XbfXUGpOw1G5res1bn79GT8ztfrK7EBwmRE
	 rnZAZsCAE4FiLVH2oj22yIDSgNk8r38Jv+Rr7PsqONkT5PJlFwyhUFf7RLue3l+lKCV6Q
	 +vwm/FQ4ugtFFt8YKPJ0opsIAXhIHdzmDYjvsAsN1JUp57Tkw5/wmTzuyjN/nRDUHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQIgwvYj;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FA0606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQIgwvYj
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1949364b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728529; x=1797333329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtwzQ9XHsMVUwRDqyAgeVMBQP0hjXbuSPUM/X93MQwY=;
        b=WQIgwvYjFDVo79JAJe8cf5BArTv/EEtoJeeXVb4zX7DYAc4hArtcIgE68YPp58+07G
         CMK8eyQRnLQqyUnn9yYpfkMekkGWMazNgzpLplnlN/7zHIVRyM5hvnBM5Xx7n+G9qIik
         wEbEH1qlDJQ4j+03ek4Q8Tk3OpyyI2TugTFd2kmFORmuL1lRKiadnxzoIMYgJrzT8p3/
         gWivrktVBaxQfYPib4HGESPylb8WjxyA9/tHSp9K6RfYGWAwirz3ZxOkzD90cNye7fMx
         WqzwdvZOQMXE/dQpznEq1pnIvFfw+j/77VYOkHeTgGnxxVsyrVY2a4G5E7DnQz5NR1P2
         +nNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728529; x=1797333329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtwzQ9XHsMVUwRDqyAgeVMBQP0hjXbuSPUM/X93MQwY=;
        b=HMT2YtmdXbOWgm7eFZIjVfBIiJ1x6cga7QvKyxmvre2GXqrKYVxOdKceSkSlOQMOs6
         0F1rEcHDRQJ7nC60BlNf7V3SdDe2nzVcBgMPAs4ovJKO/NVhKTjub+2sRzlIjiBXRF9C
         h7TF/W+LXVXICI0UmxFLxP7gUFXepiWdpCI4raXhVfs4MbFcXnVB9iFyr3L48O0RQCCd
         VBA0UrSeAeg3hX7Pf8XaJwdtjvu0tAGTbkuYf1udqzHLIlkSmvIF8hgFKAOygFG3V0Cs
         WRBMeJ2bAZhXTpQFNnYaLfMUloPes+ppknbxz0X9L6T4rXgrOXgewkgAWYXAsvz3g+4n
         uvCg==
X-Forwarded-Encrypted: i=1; AL+hErEa06d1Tw+YUoEJbo7aUz4EVSucoUI9J/f205VKt1I0+/hB2zJqirgANlwmquHpDvGSENvxyNMJ1NWXSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/80DBdRqRATLOi9yrTfLoiWHosKEpNXKNb0OBU+ClY4JQjR89/
	1FVmW4sSauvJUbERP9qJCZGTGoVvalUr1s3Uan/jOIC3yv6/VBCObHml
X-Gm-Gg: AZFdTZfXF1nHJAhBjF5MqFiK7UdsgKRV6hCSHgcHVgvnO6qL8gOY01cpDTDjykwabsu
	eG3SwQm+WnHWnMtakPyRFzlfjO/ReB73b/CavZeUzKhPIPUjrVd6ZHXa7sS1eGd6RsSFJh9KpeY
	/YQm4dVeF0HJrLb6GVxHoS4ltVHtLRZ/LrGv60+QvzkPoanWpBLYk3sI/LaYnaSnJncn652rQtd
	2TIbvTrUttO6lyAAmv3H+yRLhDAUdijxK3vly7eFKX+EJm3YlgP/Bs2f4/DssDUtB3pdPeCnJgf
	rK/tNow4ZL9HCAtxlJICl3om8R98EUE01hbaCXe3nnnkHE+Ht6vq1gYTkKOfmwahlt8bM7wawnq
	GnHCIGGqLs9wE5rNDvb+K4omV5hiW/PD7oispnQYO5HLLsvy14Qyihg28ULXYSpyNCzSHQoDP/R
	sWyrAkthg3i9ScG51u1C8i6LUD1aMXeSYKNvK94niBoy5Jz87BYHxpH2k3ghx0f6JZPBQrwWK8Y
	RQSIoJNumOgC9I5aFuoLh6daF04EIFAzcqhiAY9elQlQki72XerFLCXbrH2EC321uKjUF31D6H7
	YXL5CY7zJbU11gz9R4xYh1NqyXUCOT74Ur3jhzf89hU/4dOURpPVETc3yRLNhxlCy/FxMe/0nrr
	zJKdE+WDaQIrzA0Roy5wUTClTvMnLVLOqiR1gT5V4oi11
X-Received: by 2002:a05:6a00:2d27:b0:8e1:cbec:c9cd with SMTP id d2e1a72fcca58-8e1cbeccacbmr5580561b3a.42.1796728529567;
        Tue, 08 Dec 2026 03:15:29 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm7877203b3a.4.2026.12.08.03.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:29 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: codecs: Use devm_clk_get_enabled()
Date: Tue,  8 Dec 2026 18:15:12 +0700
Message-ID: <20261208111514.59108-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_clk_get_enabled() to simplify clock management and
remove manual clock cleanup in these codec drivers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
  ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()

 sound/soc/codecs/inno_rk3036.c         | 31 +++----------
 sound/soc/codecs/msm8916-wcd-digital.c | 61 ++++++--------------------
 2 files changed, 20 insertions(+), 72 deletions(-)

-- 
2.43.0

