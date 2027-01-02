Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889705;
	b=aO/bcK8OHV6/zKX5fqgUT14BZh7rA1yFHzgZMOX1KbsCQr0QDvJ4U7j1o7k9Hqqqu9LA
	 HSFgybkHbLqCDKtF8kPizUCGaRxAJVyxwOb8gtlfr3PNvhWDgc+bieOv8fUwm2zu68TlF
	 TRppMvR7u/omTnE6foc8HYEtZ7huHgi2U68Y1YLjM9rxu3Fio3KtDLgMm0gkCQfncxvgC
	 5w3ShkO71X9iBCJl1bqs8eyBxItCTkwulRa+gWP1P8HwFb3OWAVZh9G+WwTaqAwJ60MOa
	 aL6zrSY0RyAYa3tKvCxDiMhuW8Z8LxHm5AO/GHuv1jNx25tja8BT+DBioUpmNARS8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gvTBUsEBNbN+cVAebOvMttA4RCvGn/tUA+LrLBvmIVI=;
	b=GF1of+gFDLhFzMmYjPRfoMfsTxfYF2Bpm/6ZN4I57dokSy/Tz+RfeSTHlqjn2AXZxekY
	 oiL766sGeaga1ix1nhQbroNl+PFYMZgfRujQ7D33hhCaxZm2iYVTrKVsijvMir1yY41t1
	 ZgGGTYgG8bPt/BgakGTmDNo+mPRhypcsHI0XbWNKHYSz6nI+mLfCr424+Js21YpSzwO7R
	 U2/1hfKH8lSaa35RedyVoA6qgMvxj1Prgnf79SMHbfCM2nPPzjfgw0/JzHSHUKLqEh9Lw
	 pVAmKw8htHyL9iwL2+HR9dZZwlUh4l01en37ppGo7vV73XjH6BH/ADdfuqW7/mWgOqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGkZDQzI;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A78D606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 11:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A78D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGkZDQzI
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so700389eec.1
        for <linux-sound@vger.kernel.org>; Sat, 02 Jan 2027 03:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889704; x=1799494504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gvTBUsEBNbN+cVAebOvMttA4RCvGn/tUA+LrLBvmIVI=;
        b=sGkZDQzIFqZnSDjPO+zaLqyLcJwSTTmSY07Vfc0sOy/6AUrBOi8NO7xyA7VpDrLI7z
         HfxfaqIB8yzyN6nRivF7RJB0uTA03eg8N1zryMEZkFWnM+UYvTHkVNST+JVh+hrd7LaR
         lHQ5m+DH0+huhGgpYAFzUjSz7JgIWvXSFTzuEBdAUDc8Etgr+s/gJrrieh2L629DMjCQ
         1YXMla7anuOkLCa4o41PvKwHgISbxaSWOaEmCTnbcUCX/5d5wrYLXxTKKvNY/+/XIq6h
         fEqON2UqnTkbVXu6ihAwEPIsgVtcs0O9PnOhXJZJa5QndVf3QntZ/DbwHMblApC6432a
         KAjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889704; x=1799494504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gvTBUsEBNbN+cVAebOvMttA4RCvGn/tUA+LrLBvmIVI=;
        b=EMN7SmwqeC/H5kfbzfvFPzW0EgWf0WhLPl58ed+kp0Qbm4YEAhlflhe2RDXif5gxPd
         Zrp815VlUd/oblnwEF12z2jhe5iMQY2vFEnZt7uEIOM7ZyYgIKEMuo4t5hGMs8VIx1R1
         P/0U9LtmVp0e7hgpJ0wfD+lj2Injqf5lwvV47Z/Jzwt7CsdyBdNwhzJL2azTwpz+fBi1
         BcmB6Laaep9YukAJDjoazx8o2qM+Pja2Y8xunNHV0QNTo3jG2QBQQsS6wCgPQ61x13Dp
         wlr4jsK5NFhwj+kZ+PVrO57yZ0ZvJldaGThBz6buhiRO9oGJI3Y5fahrnXsZqnz5Pvma
         /rQg==
X-Forwarded-Encrypted: i=1; AL+hErHCIqaEprjkauEEOkiLUozwKiZXOH1sMK8kjHsOYqodtaGvMXSkdcSy/htWAGi2v3vfuJF9Gxk06qYNuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzTLa+XI2QtTeKWtlilBCA+9TNaD8xZw/8kg20SL/8oEs3iVx6
	/hiOegseoMmm9Bj1PGZFFRZVbJ4i0vq5yLk3LHIyr8xYmQeG1e/ZITKp
X-Gm-Gg: AZFdTZcFF9L7u9ucnfGOtTqLUUUuqh1uhi8UIgcvwnljjcVBvPDj6NeSGtAdNGLWCby
	KJb1sem7qncyfOK0ZPaR1StUf5wT8N3bcLDcYXnuU//xq4Mjlm9i19KG/FRNPomntFajNk/Z/Va
	vMmTGpz/7THWdl1VscJhAf5WIqhkIpGlpkYwtupgz1q0J/5oUVk+cvWpb7zh1NMGHDCmIEg7H92
	EECUPA/hEbPtxz02QPrlQ6+gSNbYoGhq+gb2SV06n+TkXDqW6w4vu/e+q0rfxK9wUqNUIvXRexJ
	/FTvbgYuyQIc98AA1sbX62HKHjq/UWmF3LVes3fsTYI7XB38N6C8TFcnPRD7EVhflx4Cp2yvTlV
	OHQpdndHRsyLZc1JJ+sX1St1tisYpVShlKL2kC2v9+sWbLPdn+Fa22vtHF52jdU4Uuby99DIzb7
	AxjEyVNKQrGqfOQAEOXnv0wgknm4RZBgoIZUB/f9vEOH+lAfBUyEbLrCJVOBNu1zL9BQ/Vo2Jle
	rFeEiSjSmK8dn9GwO9q2wPoE72dHOb+xQK8VEXSHpyMl6k47a0O/bGngRbJ+0uK6lZw/9Ew0fw/
	TgTQguSAlcvvbyamNn6R2GFDcDplpXjvCZANwOl/LDUQY5fIH4kAe6uohVeB0CYQPx37CJFQop3
	MnNZupytSTCjiFOzVQb5gB3QOX7MFlrYJCNgJEz7domhc71RJt2NP50VlgynlGBbchZuTKUvWcm
	z55Rn7Etzc
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr51297172eec.10.1798889704554;
        Sat, 02 Jan 2027 03:35:04 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:04 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH v2 1/5] ASoC: dt-bindings: maxim,max98925: add MAX98937
Date: Sat,  2 Jan 2027 08:34:50 -0300
Message-ID: <20270102113454.56170-2-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102113454.56170-1-mest2011mest@gmail.com>
References: <20270102113454.56170-1-mest2011mest@gmail.com>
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

From: Franco Ortiz <franqitto@gmail.com>

The MAX98937 is a close relative of the MAX98927. It has the same
register contents, but many of them are at different addresses, so it
is not compatible with the MAX98927.

It takes the same properties. Its PCM slot registers are at the same
addresses as on the MAX98927, so the 0-15 slot limits apply to it too.

Signed-off-by: Franco Ortiz <franqitto@gmail.com>
[Miguel: reworded the commit message, dropped the Assisted-by tag,
 added the MAX98937 to the title and to the 0-15 slot limits]
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 Documentation/devicetree/bindings/sound/maxim,max98925.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/maxim,max98925.yaml b/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
index 121e8d2d4..e5afd611b 100644
--- a/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
+++ b/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/sound/maxim,max98925.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Maxim Integrated MAX98925/MAX98926/MAX98927 speaker amplifier
+title: Maxim Integrated MAX98925/MAX98926/MAX98927/MAX98937 speaker amplifier
 
 maintainers:
   - Ryan Lee <ryans.lee@maximintegrated.com>
@@ -15,6 +15,7 @@ properties:
       - maxim,max98925
       - maxim,max98926
       - maxim,max98927
+      - maxim,max98937
 
   reg:
     maxItems: 1
@@ -63,6 +64,7 @@ allOf:
           contains:
             enum:
               - maxim,max98927
+              - maxim,max98937
     then:
       properties:
         vmon-slot-no:
-- 
2.43.0

