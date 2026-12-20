Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786026;
	b=UX6sgltTbJXdv5Y3M8IoPFO06QG1bUdCLqMJle23YGcbbDTyslTCBfV+2xqrFvlPtGCy
	 40em24c8259j26l215/hA3jtC/bTeDAySTzX18dNle7dCpRQg3RWZxTcuUe3zu75iBm5L
	 KPtH3Ax/mV9aRqxxaBRraxqu+dPs8/GOxah/4wTrrPalC7fZtMhhPGeg11G359Gt4eM7A
	 Ugo6IHQJxbL4OKZA3UpBq84awFudhtSvGKem1LS/LFiphuLFXkBOK20xnL7ZrC8JWU2er
	 p09+E/R4b+wFPqNf+aee3TV68hDexKHlUr+yrNwaai7L6/0UKaxApepud+E+xGLbBNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
	b=at4T4dTY+hPJn43cBe4sWtdGUdsfSZT3gYJNAqLMAdkIJRQBRDEXKF8wS/8OpHNqtjVa
	 2KTy738XUCQlSIiDRyRqufe2dkYtG9oPxGzR9SyVPrEhjFZ6j7fwl36H79L6Q5pFocu0e
	 xxe+E6XbOenGNlphOzE/aOUjcS/VKsEhgA15W9KmQyl8d9jfeBpBgP+bdB0dVaK5BVvmt
	 Xr8fpXRtTPurv1As3MCIvSLD+0FKSDcgRTQTj2s8aVvTLlzmDSjtSKxUCVG26lF96Vk7R
	 PD7p7k/rEGu41ebuEcTncSl3CkThWX/v7jssSDodubw9adplw3D5WBCGLaF/wwCz4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfngRQwj;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0367606A333
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0367606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfngRQwj
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-585e6c7357fso356799b6e.0
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 09:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786025; x=1798390825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
        b=YfngRQwjAnsLf6KIuCjAZ11wpKTOBJkomUr35CdPTL2JjOl76AtBNlHc/gzLbra0GE
         hcvYXmFwPIqFRPF2NJngLIKnsq0eNePrCgwZgdTwYuy5/BCbA1X+Szjejec0P7/A3ks5
         XvUeHF+nWYeNfN/EcK2rqNvWjcMlkdC7Vk4MFoQmDFxmjLnwrFhqHklbBv4Aco7A0F/o
         AhrfZPcDtlmHb/9QQdpP7WfpILAEAt98nxxUBjWqXZTmd7Xei8wdxmUUuadH5ISpY4Ty
         z9CSyRwzSlfp6SE6E4a13QsB1lOLEDmMEd1bg67U5i8G8qlCVeXrqCgpT7SxNpfv20lK
         alXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786025; x=1798390825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
        b=BD0lQtduTicB8bGGAtUYc0GVSMX1LN+Nt7cp0245iUL5h3nRO9sfjdc602dtkltXzA
         TkXveCKpdIzW7/Njvnz9bwrHRuk4WxiCXnLynTHL8mIc17ZRlef44QmuOOujaBdrl0n9
         KGtetpWuODgm0iCh8v7u9VbTn2pp/4LxtKL5xYYT+e4w8mki1Ry2DOq+IVnDcyVntgDI
         USX6h9OPS3lfuPs5GJWG2P+Sa5P0lGEFpX7gAEU3yzx9SQ5UBu0OSCvye3IggOAi32Tg
         uuvt4DPjwFZA2IFyT2SLf6WhDhGNMST4wf2laoqocWO8333lBUKQu9b8MUr4SUx4kWsr
         jvCw==
X-Gm-Message-State: AB4q+uEAs8j8xy5Rk62aKyIwWZPda+3qSajC11/KrGCxYDcyzdroPzNR
	SJ1c9/5NZreDeAgS0ydG4389xPT+UM/tx/WC/+XAJw8at2Jj2gJJDNTr
X-Gm-Gg: AZFdTZf6Ahiz7b0iDzpzsYG3IDAcpjF8CxSoO7mZQzlrrW6pHx64wFxh/Pg6zezoYWM
	5ggsnk9PLPlkJIqBlbBXmrcFU3uv6LhEKZrEKywzIyKw61sCXQukqwBAOdvwg2Wm6DilyzahFbS
	gtzDWkyqkrhpp/zjtXI2oW6YXy+nVn/M/h53UPMb+NfGbOKUnBQeEZLp5jyG4pmlnbek49JzGsf
	fU21qf/VLpZHKPO0WIPQWnXMVb0/QTuAlmO0nRY4e6dWT2VBl3nTvbfJBJbLsk42c6HG8OKRA2k
	Pu2r5SsEpk1PGYjqB2/7NjZ6E9IZ5WUn7s3AQ/uWmQcx8vcgd8pA+fG2ojVKepnTCwSjNcahtUk
	IJ5+nJ2SCK6vB+/8zlx4w1eKntvwBRMf++F9qsgijCWjOV9tbApoxu4SjoxBltg0jnKtHqfONam
	HPQXjGcH+GXCsedZRPiI8tB5eL2pkxT6QX6lMQrvadtb7Ai4y3SOfB2It0Klm4nbW0DAYUbeTM4
	YWpzoommEr5rvx2M9YtVEEI94hKKjn8sNz4VTo+AkLdbhXcOh3WyymHQmkcI+giZJQBZdOHtklc
	2Iq2D//9Oi0Jj1UrgVreZxMqU+Qx2nVh/e6ULEfaE+03Fu+DcpYT3Zf7yRlWBQPxmN5iEVH8a7G
	yTdAUAZK51drXYPvBke6sDXIvaaJob/FnuW5SgwQ=
X-Received: by 2002:a05:6808:1b0a:b0:573:5cd9:3111 with SMTP id 5614622812f47-5856877a1d1mr3595878b6e.9.1797786024523;
        Sun, 20 Dec 2026 09:00:24 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-513118217e4sm3897402fac.5.2026.12.20.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:24 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Sun, 20 Dec 2026 17:00:19 +0000
Message-ID: <20261220170019.3834498-1-bailuyao1997@gmail.com>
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

wsa883x_probe() enables the vdd regulator with regulator_enable() and
undoes it only at the err label. The regulator itself comes from
devm_regulator_get(), which only puts it, and the driver has no remove
callback, so nothing else disables it.

Two error paths return directly instead of going through err: the
failure of devm_add_action_or_reset() for the reset action, and the
failure of devm_hwmon_device_register_with_info(). On either one, probe
fails with vdd still enabled and its enable count unbalanced, so the
supply can never be switched off again, and a later successful probe
adds another enable on top.

Jump to err on both paths, as the regmap and runtime PM failures
already do.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no WSA883x hardware, so the probe was run in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, on a SoundWire bus and a vdd regulator
registered by a test module, with allocation failures injected into the
probe one at a time (fail-nth). When the failure is in
devm_add_action_or_reset() or in devm_hwmon_device_register_with_info(),
probe fails, the use count of vdd stays raised, and the regulator core
warns when devres puts the supply:

  WARNING: drivers/regulator/core.c:2678 at _regulator_put+0x70/0x80

With this patch no probe that returns an error from wsa883x_probe()
leaves vdd enabled. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cf6518224776 ("ASoC: codecs: wsa883x: Handle shared reset GPIO for WSA883x speakers")
Fixes: a02c42d41af7 ("ASoC: codecs: wsa883x: Implement temperature reading and hwmon")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 sound/soc/codecs/wsa883x.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..deb0acc7aa27 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -1644,7 +1644,7 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	wsa883x_reset_deassert(wsa883x);
 	ret = devm_add_action_or_reset(dev, wsa883x_reset_assert, wsa883x);
 	if (ret)
-		return ret;
+		goto err;
 
 	wsa883x->regmap = devm_regmap_init_sdw(pdev, &wsa883x_regmap_config);
 	if (IS_ERR(wsa883x->regmap)) {
@@ -1660,9 +1660,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 							     wsa883x,
 							     &wsa883x_hwmon_chip_info,
 							     NULL);
-		if (IS_ERR(hwmon))
-			return dev_err_probe(dev, PTR_ERR(hwmon),
-					     "Failed to register hwmon sensor\n");
+		if (IS_ERR(hwmon)) {
+			ret = dev_err_probe(dev, PTR_ERR(hwmon),
+					    "Failed to register hwmon sensor\n");
+			goto err;
+		}
 	}
 
 	pm_runtime_set_autosuspend_delay(dev, 3000);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

