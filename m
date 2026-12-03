Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287914;
	b=fABysbiW7pDgFAL8sGplXiCuz92Wlxy4nxNK5bjrOVaSwbogusCL/mcavxKwU+xEQzq0
	 1qT5J8t2NPTyWzG+k514MGYEcchpp3fIgtkvdtCz1dkWjW9cEs43YYEjv6nu3aIXeb9HG
	 p6iTMsmX6juT9p8MtxFst7XPpjCUC7ufqCeyO6d3bbHanJWR2yvm9DW53FSMwwGS0f9ti
	 iImdemN5XgTw9PO8i9ol7kOGfIPeUvNyQlVxid7RYS2jI4Gx2o8+OxgWcHoCqEGF+EHlE
	 wDq4QyePyrmOWT0ZmFujGbRVi89BIbekncuJY8MdVjfr7wt4JAktX9nX2zSr99C42ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
	b=zIHvuCKBSoYRnRHyCfIpbbtBkF/xwUYTlU+OiLNOo6CzKYVdcXn9tB0Hp/OOdOr7Fy2q
	 lL7YxuNXAUEtBOEviz1lqKk4rxdrKHQXWj3iKELWENH8Ha6WMpvgLgPfIpXCDrZNhERx0
	 MRP/6/AbkLQTodLbXlFraxwVwuQv7pQOvmRqixwl2xx+z3LrFa5uYTVY16TinfkA1e2dC
	 GpgSryawokrFl2ZiuuJscMqMoM+H4nHYPT2GIcRWi3K3jqVhKZqoOYgWv/AbpxlVm2FDa
	 5nd+gcYTrM7j77ZAFz2Hgy4uKpsk2CLQs8Fee84w9KrdcqUPuG+fSgBHQI0qGJXpl8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VXvWR978;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4387A606A338
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4387A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VXvWR978
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491971ac844so12199784f8f.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 00:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287912; x=1796892712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
        b=VXvWR97800mVvzrV9s6iHt10QbtmQO7/Rvt9eXrKUiVp0AglPx4nXRwnM4cM4GHz+x
         ktykLIWzJRf7oq5+LX/2PRK/YFFp7nFa4DROBCQDx0EgulyGtJ/Ao2WEJuw4BG8aTDsD
         TvU1odP2IUBdp9xkl2RZ5qmbSDDfQgV3ydslA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287912; x=1796892712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
        b=SXT+1VZ51A5k+jKo8f9z9zEiMeFk3BH3VLIYYy4mwcWKqEOowH02ODMRyGIW9aLmCo
         V5S3p9SiL+5a9ZnqjsBK+4PeT2BSYXytgXTj92Fbyl1nad2iR+AISj8Ek7e2Ez6paNAC
         qTA8GsJeMNNuQ+l7sQBIw6XD99CFSXecrTy/Lezx8V7xdUWQ4gT0cNX+odBVd13cLPR3
         8jdMeC1npSXnzdGBaQ5Sd/fhi2atNvJiYJcmI2YlQn0Rw5VHoDpidKv32IeEuIiwrL1z
         MTUYnRgB7YrV308gfFfjQnuq2Gpmjn+cqK4jnJEjm6qKRuBem1m8QPPJvRT9bx10sUHM
         zCow==
X-Forwarded-Encrypted: i=1; AL+hErH2Aic3brQE27GCpqjonsyIvq//jht1TFRrhhMtm8aOBQyzw9stn/DlFnR6JYHCqLGmVr03hzXkR5URXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2y0nuS94TASPPzzD5FKcCDusFD+ENenZbuYs1DJvtDoZ4fprO
	+UqnJWyNo7DTki1gMf+p59N9lf2GmK9uyfpcdD6fi69FEgI8V4CJ6pMMpKcyB0z+8hA=
X-Gm-Gg: AZFdTZef2XKLf7RxZ9/hZdIOsTcaJQJoQvL09+TSSGCFJtOPy5yKhbBrAgv3MPZRcdF
	7iYAyWGdTsrEThU5iWKXbAhl4NNr9TAHBihH9kMEN3Ft2GOIS8Ptl8QPrmE3HM3uaq/SfG7dVsM
	VqkMAqqmC76tkrw9ZMjOizH2SALO3pfAjjqdaNDqcxDrFk/41rKPK2K4R6oDrlUCoR6iD08n/1n
	iNycIgUegE1p7VRGTSWn5w9QRiV9yFY80yah4lgjhzj9Zx8YsHMVfEnVB/ZoizW1Z4R0+/U/dYT
	H7unyDLDWkL8F2KnyhOZjQ4tjRPcag0XNEhhe4fCGcWF5nmUybt/Zz2SBA14Elsknx0+66lcCwS
	XAwmPEO8Z92DwMjo0+5S041ZXa8WhyEBe2MTA9BqJGhK3wp6u3mMPyGLQLjv3+3PcFp/riq2aAJ
	PN0bK9Z/CNnycd7LqX/rnZI0xJqynDpZVGXbp9ZOkEEz8+djFeZj/LAK9XTbAoBMAA0F8hyl4Ik
	Crm9ZIoVOaCxAteP21hQRThwFtBHUIZLNa9YBNFBHrewXQWcxezu2zB2YKx9tyGZPUCyHzHl9wY
	79nSs/76UPHATXYIhsmXbnFg79n6x61cNN+82AwkzIt9TggPV0Eed/e2ZWS47QSn2mxvzrGKNPs
	5o1TCMx7N9A==
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr842168775e9.26.1796287911835;
        Thu, 03 Dec 2026 00:51:51 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm80450783f8f.7.2026.12.03.00.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:51 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:28 +0100
Subject: [PATCH v3 1/5] ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-1-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

From: Michael Trimarchi <michael@amarulasolutions.com>

The PCM1795 and PCM1796 are cost/power-reduced variants of PCM1792A.
Both are register compatible with the PCM1792A, so they belong in the
trivial codec schema.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 Documentation/devicetree/bindings/sound/trivial-codec.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/trivial-codec.yaml b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
index 9a35dfb17349..a24a21c855e1 100644
--- a/Documentation/devicetree/bindings/sound/trivial-codec.yaml
+++ b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
@@ -36,6 +36,8 @@ properties:
       - sdw3019f836300
       - ti,pcm1789
       - ti,pcm1792a
+      - ti,pcm1795
+      - ti,pcm1796
       - ti,pcm5102a
       - wlf,wm8510
       - wlf,wm8523

-- 
2.56.1

