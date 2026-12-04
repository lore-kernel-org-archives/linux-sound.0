Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347701;
	b=f0NWGYfl0iOH7iC2D+rd3wzuzOKJy0l2wwfPsz3kdXoiTGwmAWzq94l+phAjQupgBpaq
	 15AWtwWv5z1D0TysWj63Z6kRaf0uSDwYzroZuS4/3NOJsvDks5WpeZvPNcTqj2+rfPyVG
	 l5yNjYk2zfLPZFxtpNJJWhXc7PjwQc+NRkf+5g3ejRkPvwX82yMDSWML7rTbvANg8om9i
	 FUx6zneeaZQoRif61yvUZ0YxRM4/U1w1e6VS3l6UWZGkZ2F7nwY+nKerZBuz56pML9U0l
	 q2JC86Y50RV7p3luIQ8qF7nJNj31d40oOQBJYs+z/p+hi+J3HILVwh7dLqWmvQtDTIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=av+rc/2nOJ4LYw68L3dEe83DQQ5ZcGi1xPzbr4/pXGE=;
	b=Bx3BXBIpWFfNmqizyEmoZPoqH1O+PMCE8zAsiS5J3xTzfO9zCztHxbgBRglAPTuG7ype
	 eyniKqODgLqDWLm2fo1TGBnntrIBWYeQ1cWP82m0+HG1ZhJ+RXLhmA6eRZCDT7kf93nON
	 9i8gmDcAT2LuzWsLNRBLjM5eYIxhUC9n+dXtBDRoNLPPzWs7IfDsmNGlNSfbU1C34aFkd
	 /dvju5mkLY1/50OP7d1mmbxESKIArodvSzmiYrGEEOWeJQwiv188HeEC5aV+MC+OWrDQe
	 lV7OSbG6IQg2i31Gs6DQHSAmevaUgeN/WMJUDdqBJ1LowyFSFVoAOxstwVj35eIUBQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VySZyHT3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A5F606A322;
	Fri,  4 Dec 2026 01:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VySZyHT3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796347700;
	b=bmkEr3Wc/Po4l/6CajgjfeM38+zOp+8If1R/ZeyQsPQ38cpyHqywwMk6Y1+V6awv01F9
	 bkXUM6GWcbn66GGk2ZHgKvYHoW3qN+Q9/00aQkZLcPsIpTscrNu1WIgLT4d45Q/DHyoLK
	 ASLFtBp/2MW0jWTANyZVEBIyr7KrusdRxvTN1eYgIrHV9ZXFhOhobn4JNtEvGWxw6JyC0
	 jjVzgwF7J5J6/ov+MQCg9ZubPsdPwKBh3EAafYJ53MZksuvyZC+g0IKzbspCIBwmzXZAc
	 Ksw9Zbzv9jADN0KX91pkTtCZETcqx4p0ulE3GvHsA5guxjnN6HmHQkAMwOQ3QQ8DQhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796347700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=av+rc/2nOJ4LYw68L3dEe83DQQ5ZcGi1xPzbr4/pXGE=;
	b=3W/S8G4cRmExHkHsU6LWKJKLneoJSveLukwZ4JIA0IGlr8IIfzmOnh0zcD2LXYmpp2KJ
	 9Xfle4IM7QmX5DKZohRWjjoyE7wRUWkwS/bz9bLIjN5uO4pAd7RqbIA8g2jNDsnJv907K
	 3qFvUJ+s5WP5gHk3012bzwD0DT0Vr3EdsuMwZh87Bj/aG/RrDi/N+5WdbBul3Jk2WqKVp
	 1/YonBaAr5cNTFECaX32PjiKubKhP7/8eBnc0Z1iJSgkbzWsakpxJrbWkvPeVu+RzqUcK
	 UcrxAAojRKFbBXeAMSiOLSevdShkafTz1sApyVC/KjnK8ZYcqCbQ5WAibz6HycApqdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 035051F000CE;
	Fri,  4 Dec 2026 01:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347700;
	bh=av+rc/2nOJ4LYw68L3dEe83DQQ5ZcGi1xPzbr4/pXGE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VySZyHT3ry/ktMp/urVSmr4aNO1XsqZiLsIISLdK43D7B1XCINfffGepGnM7ghfeT
	 KzBzFeMEsYEXhi01Tg+xc9PFat6ODFAzaPEU6UV5FVyPnvKUW0yID2kHj0KLI6QjHq
	 2zyBdtntYRMpxHI9/H+tiBik0q1LC3aw0LYAj24LsCLID71aqDrQPItSTFU0ik7n7T
	 EiYCSYY2Rx8eBdkhF32RdioEESTqb94nkWMXOWeenMQNZRO/H0Ouk45+1KrrIuPAAz
	 JZnQIZzwYstiL+wSdG0fdXgrUoCLVtotbtk4rAFKWoLx83JAYpZyO9tFqeJB0gvkYC
	 ieLk9oofFQxUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84A8341D9A;
	Fri,  4 Dec 2026 01:28:19 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 22:28:19 -0300
Subject: [PATCH] slimbus: qcom-ngd-ctrl: Restore the interrupt and RX queue
 setup on resume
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
Message-Id: <20261203-slim-ngd-resume-irq-v1-1-05a85b6da1fd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqEQAxF0a1Ixh2wShFxK40DPymNaLWdqAji3
 i11eHi8e4CSMCkU0QFCGyv/fID5RND0le8IuQ0GG9vM2DhBHXlC37UopOsUZvljYh25LK2rNDc
 QnrOQ4/2pfsvXutYDNcudgvO8AN8UM6p3AAAA
X-Change-ID: 20261203-slim-ngd-resume-irq-32fef64ba481
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796347699; l=2114;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=7QX0Rblzm01AUo3o2MFaYAwX9qiOzV9i671LxWWpiDI=;
 b=rvT5f3jHwtnvwpKalZXZalk/HX5HDALhCiF4duxwXP35chzwc/TFIBLgfbYsaqSgYMxTYNVbG
 m+bJKsbh+gOCbkWmaoqM7F2pE6P3JKA1CnuKwdhpJu8YfFjpmbvtV0v
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

When the NGD resumes with its logical address retained, the driver only
sets the DMA and the message queues up again. On SDM630 the NGD's
interrupt enable and RX message queue configuration registers read zero
at that point, so no reply is received: after the first runtime suspend,
a message waiting for one times out.

Program both registers again when the interrupt enable register reads
zero, as is done when the logical address is lost.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Tested on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's kernel: with the patch switched off a
logical address query after the controller's first runtime suspend times
out waiting for its reply, five times of five, with it each is answered.

The vendor's driver does the same when the NGD kept its logical address
and its interrupt enable register reads zero:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/slimbus/slim-msm-ngd.c#L1351-L1385
---
 drivers/slimbus/qcom-ngd-ctrl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index a29e57303046..284a9e3cc2fb 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1292,6 +1292,15 @@ static int qcom_slim_ngd_power_up(struct qcom_slim_ngd_ctrl *ctrl)
 			dev_info(ctrl->dev, "Subsys restart: ADSP active framer\n");
 			return 0;
 		}
+
+		/* The NGD can keep its logical address and lose these */
+		if (!readl_relaxed(ngd->base + NGD_INT_EN)) {
+			writel_relaxed(DEF_NGD_INT_MASK, ngd->base + NGD_INT_EN);
+			rx_msgq = readl_relaxed(ngd->base + NGD_RX_MSGQ_CFG);
+			writel_relaxed(rx_msgq | SLIM_RX_MSGQ_TIMEOUT_VAL,
+				       ngd->base + NGD_RX_MSGQ_CFG);
+		}
+
 		qcom_slim_ngd_setup(ctrl);
 		return 0;
 	}

---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-slim-ngd-resume-irq-32fef64ba481

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


