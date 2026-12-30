Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620252;
	b=ubhnxVA0tT47HujW4v1aI0U/jiJyrUS0WOB2K9pv1q4jpomus9y4dTXuyd1KH4dmSiRP
	 N883rYOC9QqrsWfZDeHVduZ/rHE2QBeMP8hepNlQuUPPstCOh+52YGcdxHOH8zvbJFKFY
	 e1z4L0pLAKHkhN/blI4t/25gOZA8rOzpej+Y+9zNJ7rVl4b8N7AQeiGV0KH8zi9UglPWm
	 DrZLBdeuidxHAT9K3Pnobv9qCWa3kZiX+WtnlIJNAYE7kqlf1reiJedFJKqL55ITf9wyi
	 YcT4E4beqHxsArZAv7wF3538DT23yGYYxpcUxFVo1aR7qbE5nUVPEbAjvKVcD3HSHeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
	b=T91lg158cH68d6niBhBBMxCoSB3d7LI0pt2KFQij1UFr1xM3G5T/Qmt+sJw1Mk5vwfzJ
	 ze/WSr8f7DZwO4UeMb4mXd14vKfKuoh/lQBmoyuEJfjJKSnG2L8yeLYekmA7RQWrPSS+x
	 acc16/A+IYJ2oIYuH9D+Da0lEb8ozXfmaOvohULFzz979qTWs35banj3Y9RwcuyEmaveG
	 oSgslA2j9RyQRAomlHe74htDbI1UwsAzHiE9ln5RxtebZ6kTmRs1NLYu411qt46gQHw+2
	 RLiGM/F4jaGysWVI9doLj7ZHfvz6YUmm2kZ8MWjzP3tut07tJvxMGByq4/KX2j6YbHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJwcLhia;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDC0606A686
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 08:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDC0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJwcLhia
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so50439855e9.2
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620251; x=1799225051; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=CJwcLhia17UvnZcx6aBUKv5fIYQGumEx7ix6jvr+5MV7LgPL/GRvDGf2rKW7iSVjf+
         d3+uh24Je+rrUKscNVt1Ckisy3/uL67nIKBdyLbPW8n4XL2/CkEqlGfEIOAQ7dk7TdDX
         7DjwsQtyHhTlkLsRXV2gx38q/k/SZzh7WOoPQJVVY/MQLeGFG2wsBqGgcROKtd+ebv5d
         cE49z4bdXliEC1dIqs6uP3PhSxNxtByq/D5vL7MW4oYDz4IZ/vlkk8S/U3BJb9ooW5bJ
         CFiiFZHRTTITAAI91g57NDDX25tF9+LXbiuluM602VpTQw/K3Y5yq7/fKe8ip6q7OcSZ
         fm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620251; x=1799225051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=dnJCNCnMfu2oX/gCD8/U9S8R6aKaaDjeIuv8F8Q8L5ib3G0p9XB5zZ45iH7EndVTPf
         NovoASGGYgA0XhpD08K6SRCakmL5qvfX7bpu9B4GtS07Kduhe652r+DvMbSisdvs9sJR
         U1BWygNZNgmNQOe/k2BuJoZ31WQc2/MO4k/8RZcfQkHU5uce4RrwoVAX4vBDHfJ0C1Ex
         6aJ4NsoFgCnh2iHDWN1ZD90LWb7sjEFzHho7J23Oge4P9NUKLTxHOkzF8NRrK+zwM3cj
         FyaplVF6/XfCCbOqbcZAyDc53bsOcdBLY7NXV/hJ5iEawfhi+3KMh500fyfPMWV7FJYp
         cV5Q==
X-Gm-Message-State: AB4q+uGqUt+Pk7XMvCU+sJOXXusMZc41NISUyql43FG61BteymLt1Mtx
	EeXGdOGnalETVCGPwMMwLIEaPrKHHyxGjXjxDghahjgZwmyn4db8DVUu
X-Gm-Gg: AZFdTZfeXD49ixuPa6QyjnethyeSw/+oYtC09vtwKfa8cQ9sOhZdQrWBtcDvJUqpuM9
	+mzchRP9Xbty7SWDB9DsmpzoP7CKC5N48ziyLqsUUs05D5jntW+0urI6m/y9YwJpI9DqMJOR/BF
	p3864Weci01jxNAzGBlG+ZPuqsQZ4xNid1y+Tr+D5GOGHRkTyFy7tjhi33xkMGOLgDhgP9amA2T
	tPahRtPWF2Zsd5s97bX1XnGWaiiv8ZpntWCK6MHV3y7xZzQKfBPJ6InPIkPD/dvvZQG25G1Q0/w
	KY/fzH7COQcqCg0O68uCskpDI2JcFsAqdkm45Bt4AWzz3BTGPOeZFKJLpK1RgmeI6fNd7Wr2Luz
	RtHyA3aLQ/XujxJmqjMf8OHLK1eRTAXycNAeZLo/dV8m7kB1el4uUZ4s9bjlEtE8PTzTTlCWGza
	NtbYZmbuZ/w5KWzr1knAQ03K4xUCyKESMz/0NiXpCSmWgYfR4VeYh3tPptube83IhrsQiQAmmda
	NpMHeW9E9u2NL+o7HtrVazhKYD6rT/gbqz6MahRPpCSnEzlVcj0yKR4Xr4Yamv4bcTmXc85GzF8
	3VupdBt3I+KirYd7aWyUZaMF9GBqhpbjWMCT0pXIbImeKJ9H2WLv6w==
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr464689045e9.8.1798620250835;
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:04 +0100
Subject: [PATCH v2 1/3] ASoC: dt-bindings: mediatek,mt8188-mt6359: add
 WM8962 sound card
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
Message-Id: <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=aGs+wLG1P9+0vQTirJslXFrdF+tz02F8OS45Iog6+OWkySVgylr32he1ggnY2I3M8iYceMIqr
 0piszllzf80BAmp/J86H9cgKSpiZrSydliFOMWhHswMBIDJYPJrs/MU
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
Tungsten700 SMARC modules.

A separate compatible is needed as the machine driver has to expose a
different set of card controls for this codec.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
index 539de75eb20d..9e1da39dd03c 100644
--- a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
@@ -20,6 +20,7 @@ properties:
           - mediatek,mt8188-mt6359-evb
           - mediatek,mt8188-nau8825
           - mediatek,mt8188-rt5682s
+          - mediatek,mt8188-wm8962
       - items:
           - const: mediatek,mt8390-mt6359-evk
           - const: mediatek,mt8188-mt6359-evb

-- 
2.43.0

