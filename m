Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810880;
	b=FtV+6nTxnm2vap686Mtdn/qJKVh/0qNASSL6rF3nySqeXyJSYLIQ8EnrJE8JNUt+7Btt
	 sWGgQYT5I48JyYeeQGqByh1zHYOP8H59BdboBiV+0RhTxl+Hc6P0sR0P+4OEFjtGhB8LY
	 4sonaJIgVchWMkibGrgj3om2tHLIOJcJrN+7qFTdSJtaZWLg5M5KN2lDI4719vAwheC1O
	 I5wlI3Mw5Gz4tmP5Mexu6Ptzf71Gm7xLs3JTA0vM+fTytWbxnl3gDXHWSJTNPG6QhHze/
	 baJ10Kvw4Zr82ndR4dcbq4dahtuZ/Q4o7XRL7Xv2+/EwWA+ovI0kfB4tgSqqJs5BHAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YDCQ/sd7x6dvAFDGDiXB2I1XTQP1WNELAEq8jwjFJHs=;
	b=AC+hl/I5LhGTmNCdbRrFz1GVtWeY6Xb189doG2o8BF3MoPzaVMZmnTMU1Ii4VG8w9yZe
	 B42UB9Ij4WsM97oVi4HVBPRRgjSzTKcdRj28tjFVceFa/gzmPWqV5GccitgoyaeVTZNJ2
	 xBVNGaYguGtiaxJ4gSo8hkvooLExRhGltxFkTw8wfFC793zeUsSrUruZmvxJiItp0Dp+k
	 CCpr0XbWJuN6WfwC7AcVTt6mWoD2OYTiP3nIgcpEx8ZeG1SwTCn/EfIRzhb6VDDzxJOox
	 Wkn+iug24Tyvzj9vAzTSH6q0Mjftu3sYTRBK78Sz0UNsONT/0io79AC8VXx64iwOCAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eniIkWZV;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E654606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 13:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E654606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eniIkWZV
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so2410583eec.1
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 05:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810879; x=1799415679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDCQ/sd7x6dvAFDGDiXB2I1XTQP1WNELAEq8jwjFJHs=;
        b=eniIkWZV5tNh+m0KM0TuB7zTMEo/F6UwLKGt1IyBiO2Qgq53OYTn1CU4mqV1djdnE2
         ksdwUW2a5opjgs1D3mOt+ILMcVPP6mvOgrkw/13GA3jjrzO8pvwe7lPjTDURwGeVBBCk
         qKOOBAgzW+KEWZ9BevRBRpgwcrLr+d/3QfM/uF8wmNEU/2VuhrsVkaVyLCnXcV9TdxkF
         ejhsB4atwgQd8XkgFtHDRNohLmw45f+WM9R1omEE9Kp2DheOGypWMSoKD7oKRBCJbmiJ
         BIWOdKsymT/b4TwdfgDQW2I6Xh8gxnWDoyg/ZwXdjMfefid67+sT0e3CD+hL3smvrrm6
         hs2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810879; x=1799415679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDCQ/sd7x6dvAFDGDiXB2I1XTQP1WNELAEq8jwjFJHs=;
        b=OoGXz/TaW1LyqMZ4DY4QkhBBmn73rjFFFF0e7mNxbAfIZRFBL7qpBchQeev30TFra/
         aQW3VsJtyq1nm7G1OK+YucaEEQRY7RyrvDWzxZfnl6iBrIB0YOvYaLpYnz5s9mlHvjZ4
         hPsKOVBM935LrA7PCkk9Rz0nIXxkb39G5pdpGwbhgsDfN5OeifA/vpiE55VWqi4U+GJg
         hLiBuwmJJvBi8E3DLW5bsY2B4R2TGQpSIa8PiqQTo7h7nZOQMXZ2xV9hofSwBjipAeqb
         HdGJV725m3Dk5pxuSwlfkjZqoTozeZTK2NHntlDecBjomGzCTxu1ct8pe0uafQwQHTDM
         9wqg==
X-Forwarded-Encrypted: i=1; AL+hErEOhZOBDLJ6auC2LxSLGtjGaSZNZ1LeHuVIT8lkFVVV4yCr+ZmSSymD9fDKqJGwTleaZYACToK3rMR5XA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFz3cshbXtPYv9fK0datPkChmHIcPSJyDjW75nYKOjwJWHJiy8D
	GKFIPWf85rt3kPNTigkn63eub4ChK1oUukTjnWtLLBNS+Ot3HjyqK7kg+6xeiGUSQL0=
X-Gm-Gg: AZFdTZcfVRcHH8U5DsJEY/u2EREUe7s1LkvDeUJ9mEmm1lP6ztPVVK89EKbUhgmzQf7
	XTFSeAuGIpc1VOxHZxL1Uzro1KhQgWy3aWqc60z23Vg7TfOZfh4toh1WChIO09l6kVPpygTckV5
	zPjkilErS5knLSuX7So7gqvZtAYb8d9VQ6YJUZW0gXm4yhqHg6uUWoxxTYVe0KXmrqVxovolkzT
	sjhVSNhN5xzP2Wn7mQPEbikd6Jgp/X08mcXdAxEBuPtTWYfHLcnlAoDUTmq+xYnTygnYBRhyvQg
	bW/Wqd0egCkW6BwmC0lEkgxHLa2I5TVZsgVRNQU6fhteO1m7XxjeeN+Gg1QZ8BpAJmonwD2z1SZ
	41grgUMF8asUpxAXsxDcmDgLXJW26rzDaaSlli+wsmoBSYqummHcxhEnSmXpqHpPoDH9hKNThN+
	krAPof8oa31sjTZKYu3PsS4sDcR3a2BmzFt1P+Shbz2/1LhjAUn3jprIkUMP+zVaVbJuPOWJpDf
	4d93nIwAj5tLgOO8k6v6TF/lHDDJoG+HG4iL/YsYveS93RJZrdGsvqjCB3ccjwdwINfEO2Zmef9
	+TkKCM60+ACZloIpf9i7kqFB6w9wtj2RH9/F4lI15CYr/BDn0HrlE45Ih9PR7EEbmHTldzw7QNN
	lOSZ5OOxDshNNi3LrfE8Y/1qTlXUt8h9x7sdbxY91aJev4+CQQXtjopiff2wyVm4=
X-Received: by 2002:a05:701b:4591:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1c9b731b746mr31625797c88.14.1798810879411;
        Fri, 01 Jan 2027 05:41:19 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:19 -0800 (PST)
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
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH 4/5] ASoC: max98927: add the DRE switch on the MAX98927 only
Date: Fri,  1 Jan 2027 10:40:47 -0300
Message-ID: <20270101134048.59477-5-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101134048.59477-1-mest2011mest@gmail.com>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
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

The MAX98937 has no DRE control register. Its translated regmap reads
0 from MAX98927_R0039_DRE_CTRL and drops writes to it, so on a MAX98937
the "DRE Switch" control was listed but did nothing.

Move the switch out of the common controls and add it from the
component probe only on a MAX98927, as max98090 does for the controls
that only the MAX98091 has.

On a MAX98927 the switch is now added after the other controls. ALSA
restores saved controls by name, so the new order does not affect
saved mixer state.

Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 03a7c5003..71aeb1cd8 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -613,14 +613,18 @@ static const struct snd_kcontrol_new max98927_snd_controls[] = {
 		   MAX98927_BROWNOUT_DSP_SHIFT, 1, 0),
 	SOC_SINGLE("Ramp Switch", MAX98927_R0037_AMP_DSP_CFG,
 		   MAX98927_AMP_DSP_CFG_RMP_SHIFT, 1, 0),
-	SOC_SINGLE("DRE Switch", MAX98927_R0039_DRE_CTRL, MAX98927_DRE_EN_SHIFT,
-		   1, 0),
 	SOC_SINGLE("Volume Location Switch", MAX98927_R0036_AMP_VOL_CTRL,
 		   MAX98927_AMP_VOL_SEL_SHIFT, 1, 0),
 	SOC_ENUM("Boost Output Voltage", max98927_boost_voltage),
 	SOC_ENUM("Current Limit", max98927_current_limit),
 };
 
+/* The MAX98937 has no DRE control register */
+static const struct snd_kcontrol_new max98927_dre_controls[] = {
+	SOC_SINGLE("DRE Switch", MAX98927_R0039_DRE_CTRL, MAX98927_DRE_EN_SHIFT,
+		   1, 0),
+};
+
 static const struct snd_soc_dapm_route max98927_audio_map[] = {
 	/* Plabyack */
 	{"DAI Sel Mux", "Left", "Amp Enable"},
@@ -658,9 +662,18 @@ static struct snd_soc_dai_driver max98927_dai[] = {
 static int max98927_probe(struct snd_soc_component *component)
 {
 	struct max98927_priv *max98927 = snd_soc_component_get_drvdata(component);
+	int ret;
 
 	max98927->component = component;
 
+	if (max98927->type == MAX98927) {
+		ret = snd_soc_add_component_controls(component,
+						     max98927_dre_controls,
+						     ARRAY_SIZE(max98927_dre_controls));
+		if (ret)
+			return ret;
+	}
+
 	/* Software Reset */
 	regmap_write(max98927->regmap, MAX98927_R0100_SOFT_RESET,
 		     MAX98927_SOFT_RESET);
-- 
2.43.0

