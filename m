Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959116;
	b=UL0FC7EsXxaZKivzeDNG2c7J2OzaVrCJJyXEVmp9fzOIdl7+MIa+XDRQprikBYCoxuUJ
	 I3HbbdDv4WzFjK5M6JZ7JrHmHPgFWG7wj51e4B3DGCiVf3t+lY02rmKN1eFr+TiaXmNM8
	 LNfUILGOr0TJ7Q6JhHCoUYFVhtrQV3YrZyqvtxIcySWvRBNW94buTjPebMbRZX4+KXebX
	 ttCjcdqiysySirZPZS3cd54UQMOFO89Q7wwaKb7Umxh4HmBxPwBl7gBVLsBaABzLtX8ae
	 KA+gZuw01XLUAwSKvHw+/vUYTkNJdDRxcwYu0nJDLc+SEB4X2cU2gAvHLU+AVri93cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=;
	b=FKveQsdUmO/7Tgwti7vq5/FUPqw+Kdq84s0BZY71vA5n6y5UIx7+e3eexda1tcjv5ojZ
	 sjl6ZOPnXGYDqwTEjc2yZB4fCo9hYZKVGjUfb1WKKEu+7YBCZidhpkBo0X1DYmb32MspR
	 GtwBlFRmXHW7stif80MHjgEa66B5M96RkK2SDaBvYiaqebVBtt6d0sJgb1O2MZgfYoMOL
	 cXRURm8cFKu1h1BRHxH6/IhH6KC2HBi1sMHW+qU0kOmj8BQ5kVlejdIx7MGU1UjNuAn78
	 tJh/4hnTHjr9fvdjGFMN6nyN6Cw/aCZ0KHY5R/+YrcPSswVXZ0Gi0XC3M5bfYppOptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="ihsZW/pR";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02379606A336
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 17:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02379606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ihsZW/pR
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso10045545e9.1
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 09:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959114; x=1798563914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=;
        b=ihsZW/pRKvcKjq8mE8kE12mvsob25jtc+8vW6fv4YjHmPDbGHKY4Mrzqh282xquMRI
         Qi/SCpvzeAiHSzVevrB13+HEVS+vQFqG+CW8KfSnEcrd52JSenfNa6oZdSPJ6/HeJOqX
         Vjuyfa80xQ//SXfL/aMHXXcw18gBiOOiOiGov5CYObgoqm1pTS/KrsYlRZ15CQLaRQ+o
         9LxmSjkUINFzpkxI8IHL1LkxdGj1Eicw9fDeWQcLzNnC8ther0o1Y0YAuA1j72U4w+hl
         TSeq1/MkwSOCokWYBbgUPKMWMLneMvZS2R0PAkewGUu4y7AZAlDsRFGUuh0wdY+BPk4N
         IjMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959114; x=1798563914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=;
        b=ASrPQFH/vG0o90BNxDMtdpbtcWWZKCrOL3B+4bQhsH3U+au1xqU12+PEQFNVFFRmT8
         bEK23zkUAF8qPpdCL4HfGcVvfeZiWx2xFQ1DritGwToWgJZIfmw9WjI3zfNZhQv93LzU
         u3MCrHVWZVPchPet60CdbNXd/g4sb/nXKgX97+N/z8gP8eoDBEhmynmGpYqE76KRg/EI
         B9HAK8a/Li7MITk3HYDTTLi0HK4GuF+jpasVIdkiOtPMfKoRRiEve78rh2M3h8MKlmNG
         l6rDABCazymDfPop6qagDDc4XikjpRkDl8JUe0J0W+bywTsan9ZA3BfMEIgEdXUuIt3U
         4hQg==
X-Forwarded-Encrypted: i=1; AL+hErE5yUjkfCFRknxq3McPD+7XUXXkx57DRM5hHPRfQLXRyZzFUOiHFt3Y/UrxKEObDcCrHO8QsseXI7LydQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGONm9xmb5B/A48clRyo7TrI7Zf8lI2A5cbvj8kmzveAb24RQug
	MyxTgB83J84sn91wEVh2GTiRWkYGMFWCEy/BfdfzHWWy5hOEErBe/muQUIgnFy3GHQk=
X-Gm-Gg: AZFdTZcU5xnFHXovnXLXaNKTvyGtKSDQb5zsoq761y2neVpRogTPsTlD/EpPrdzkI1m
	GdPD7vGXmpYlu3WEZ59O49HPFr6S1B2LNXPSwy/j1W6Gte4WH6Q8DtYuvFa0O1om0BG11GsbePh
	gCbHeXqELAI5ljz8eXmsVHU6V8cMeZDbcNOm9d9mIbQQM9FRdNTC0BfFmO7lJ1msCDCoOz+2FBb
	cIuOyxn8iMkX8x3v0q0ER/Zhgv/fuELSzZIuRbYsyzBa2owASnLNMlnQvSM3BQPejpO77bMrko0
	BprjjfCIIX1e21kyS6rvI5wHKKu3urKBXNmOwiJ7unIKtBXnW4DevVD/2ZioB1nfiuPMWtJYVeb
	S841VbKU1Flxto2hJ+E9T5Vd44AojnyZTXxsuxtWJzWvmXHPUpdHLRKH5qMmyppp9lWUVoUQmz5
	CD8EIQcevWnjre7jb2/iCRXYqWL/YYYPGFpwWidRnNMFaNI7+bfy20HRDRgwOKeNsk1oFZVdvfp
	EJV+xeXuXAkb7hXn7KxV5z1379Laj7jrmquIA2pb3rUnBmtcQC4bXDED6JxE5yjDxf0kYAvb7NJ
	BV8f8xg4HIHsUgpJG8qqs/dnUmad0bgux/WCB29zvbpIZ1Y=
X-Received: by 2002:a05:600c:3b01:b0:4bd:ca2d:63f9 with SMTP id 5b1f17b1804b1-4bdcf8b92c1mr50042325e9.11.1797959114193;
        Tue, 22 Dec 2026 09:05:14 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:13 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Tue, 22 Dec 2026 18:05:04 +0100
Subject: [PATCH v2 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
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
Message-Id: <20261222-audin-increase-reg-range-v2-1-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=qElZE6u2e911EEUpgJ+ieRpSz+4zeLrz6il7OoQT1kk=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa0+0s4VP+DJLk0X6FFML2+YO/QJf5h/LHbLes3F/S
 d+2bsv5jlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEzEdgPD/4QDeq0yPxv/f5iZ
 IPvoEOuJS0srM3jPXn2Uqrlxt4///NeMDLvl32klnd/0UexG++8sy9i9Rzd1hNg/t+jeXfVmaXi
 QGScA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Update the example
accordingly.

Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
index 4df4796623ed..e0045f6566a2 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -60,7 +60,7 @@ examples:
 
     audio-controller@a000 {
       compatible = "amlogic,gxbb-audin";
-      reg = <0xa000 0x148>;
+      reg = <0xa000 0x400>;
       resets = <&reset RESET_AUDIN>;
       interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
       sound-name-prefix = "AUDIN";

-- 
2.47.3

