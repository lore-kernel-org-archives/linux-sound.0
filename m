Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980478;
	b=03y/xFppUsHPqZiRXoQM6AzWNNsp/bmVNp8ZuZjhlx0Kyp4V4nXLHhkBuIdV0VmISQ3/
	 3r5XOgW2g1PNw8UBf1QsFHvDO75Q3UiTH66U9JucwEcxt1D8n+tmpoJQ0p1z/LaWU4Jat
	 meN6DYa49nwztRFbOwUt0ybBcNK9GTDtJbxq6MKw1DXEj/suFhndP7giLAIRqOTZEVEEt
	 C0B+YLlxwtkadG9/Wss9Ne8oGuF/E8BK4DMRXEDHs/aVdbjEs1+RFQQUSAaPMvVRVZrB1
	 51Hz7cZu9fVUXcX0SjgwM/G+cH8nlVdocpaoTI1r53V9ffYPlhCUFY45ARmNy963CVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XPjP8OMZKfNE5twsZ6beKdhu74YMTDeujr3Cedb74q4=;
	b=B1nwaS8tBf1ZjbabGyo6+UX0VdrZjeYotFBZmVBSVw3K8vNWc7g68xg0nWZOVWS9ZS1+
	 Xe2VxGC5+58HNA1Ln40rEs2P5SltaDmcUASBLS7CSDQGv1jqh2UhzvxXJJAAsEdura9d6
	 9DwivkgOkqS5G46yr9DBzBK4vAbmGBeWqm4WYG8uxqKfDPJq683EBLnZiALKpHSHhzPkl
	 4t0kkh/7qArvUb+XhYLZt3rCk9tLf5A+6CPmQbTBI0ZgPmfmoj51RAjd6LsDsUo1JQHYw
	 oaBitLPkD5/F122+ShI/rntbNL3gDajE0kEujhNcfqsZYPpTFlpGDIQ9yy5zAg29vXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyfy02eJ;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CA1606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 19:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CA1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyfy02eJ
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c1479a959aso7514784e87.2
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 11:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980476; x=1796585276; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPjP8OMZKfNE5twsZ6beKdhu74YMTDeujr3Cedb74q4=;
        b=uyfy02eJVzdgXBWT0kF4qaPTTrQPF2gKcUJssAGGrRZ3nVept0k56a6ni5+GkvExs+
         bGfIiA//atfu8gFR15dAGkARxKSzaRu99pl2WDDyVJxJnz7CRyk8uwRNvlt0v4zte3Kb
         YHOz1d3sZVlKoJ1yUDUkLPMFCyB0xSMVzrcGyeLE566vL9mD5mVoEoB/0uOtrVav6FR9
         2VSI9T29YFjTa/CueuJETby9xmUnoFkbEP/OsCxifrBvhPTEQRttlTvDd+8Dsf3DDtc4
         62xihY2XPoGT+II/pgu+VMyDhKg9qCa/GrwzmGT5U7pf0rM9OIpuqlbq1BF3GwEdtmf9
         6pxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980476; x=1796585276;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XPjP8OMZKfNE5twsZ6beKdhu74YMTDeujr3Cedb74q4=;
        b=Dy+phSt3+VT8WYqO7eH3hqrbg+04pB3gIIRGA50YMJmpbdCCrC55mCDIl+QF08kOgh
         gkcHX6GJLzr7+o7eq/GLPMKODxl0XkwozPcDqZW8d50MVlXSGupnPtwUq+u/+3Qi9yBQ
         x9j9wswtlrxbaAFCKSTo6T6yCExN4ZjOAERWXYUOC5ythrRh0n8dw7HobKqm2l3RiHjn
         KlAN/fTFKaQ+2BKVfckIka/6bsj0lt1juEaVWU1Aw90y6lTQJYyWLSgrDoVUJeBQKoX4
         jExaeNCYyajCy7sAu2POiTLyTkmz9pcaGk1PRB2DwyHmuhlF+taDmClRD3dbgZje6VvY
         ERYg==
X-Forwarded-Encrypted: i=1; AL+hErFE82FwBqHonm066efq8+y6PArMXNsdBSHXwShGLxAEfH4iZ6/10Awj9c9tasrKqizmLnFOkib8MnohDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z92KXlYvDVHoMIScyQ5C5F1J6But+uDUvK2QAMuA7lzhazjKCjn
	qt5L3V3KWmZqQSY61u0wlSFKlco/0QwUrR8GT0+J2Jfp74bMKuA/wiOs
X-Gm-Gg: AZFdTZdPm3NCpkFRvRjD9fDL/H37FVVf6tqd3g35b6uShj7Qv8gfWWaM5B4qyIDfhi6
	qV8AmDp2QSgKwDRB/hURvOwIPsPJhsHVm/LlAkf37UNf3I/txviUh2EbPsyvbdPmFlLwEVRA1+0
	SpLJ0GtX23Q9raiUEd6N+iWhoPw/2qxVDdGvhM8SYomrbeKCBj6X6yM4HEJqGhP5eO5BpWw1SNs
	QeBda7rWUI5VyY3dFi/f8zT60VYcBkHDtn800k7sBNCJ0R8MlYq7T9av60ULVlObHU0MwNHEa38
	EVmePfquClnTtI3CbH7WjaUttnKYhVHKhy4QsCLXH85plS2hGLd6BnE7NIVOBNC6AJVXe7PyuTw
	0//+zFuI47xc7OeS9j5fwbAwWURzgzQ0pbhYh9g6Y+z18ZTLfYyX9xV0dPDbN3HdLvd4/C5IT+x
	JC+d6KtyUpWyN6Z9udnCtxNZpNF3FI8XWaU6xkUme7Br1Q+fjZifGEigvCY4McJr6Nup2bgaxU9
	ZKmZ4B4O/7UmdMsctbyKwDSRTCVJUuuCgeBTdlSHc0ErUdTgUomOeRwxCP4AFFbyzay4BBM72A6
	ugK73QNwYkaIyT67Pcv1A9lcvgqsNlk=
X-Received: by 2002:a05:6512:3503:b0:5c1:4a42:fb07 with SMTP id 2adb3069b0e04-5c1bc84b95fmr8924969e87.64.1795980475856;
        Sun, 29 Nov 2026 11:27:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:27:55 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
Subject: 
 [PATCH] soundwire: qcom: handle interface clock failure on runtime resume
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033513.2.3324784559138164822.pattern-ext-053.3@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

After runtime suspend releases the interface clock, PCM startup can
request a runtime resume. On SDM845 with WCD9340, an RPMh active vote
for the parent clock can time out during clk_prepare_enable().
swrm_runtime_resume() ignores the error, enables the main IRQ and
accesses controller registers. Runtime PM then marks the controller
active, so callers can proceed with I/O without the interface clock.

Return the clock error before enabling the main IRQ or accessing the
controller. Keep masking the optional wake IRQ before the clock call
to prevent an asserted level-triggered wake IRQ from retriggering on
failure. Unbind can proceed after a failed resume, so disable runtime
PM during remove and release the clock only if the controller is
still active.

Verification covered source review,
arm64 builds of qcom.o with CONFIG_PM enabled and disabled, and
git diff --check and checkpatch.pl. Runtime and hardware reproduction
were not performed.

Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/soundwire/qcom.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index a4cb62897192e..0274957d1e48a 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1787,7 +1787,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(&pdev->dev);
 
 	sdw_bus_master_delete(&ctrl->bus);
-	clk_disable_unprepare(ctrl->hclk);
+	pm_runtime_disable(ctrl->dev);
+	if (!pm_runtime_status_suspended(ctrl->dev))
+		clk_disable_unprepare(ctrl->hclk);
 }
 
 static int __maybe_unused swrm_runtime_resume(struct device *dev)
@@ -1800,7 +1802,10 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 			disable_irq_nosync(ctrl->wake_irq);
 	}
 
-	clk_prepare_enable(ctrl->hclk);
+	ret = clk_prepare_enable(ctrl->hclk);
+	if (ret)
+		return ret;
+
 	enable_irq(ctrl->irq);
 
 	if (ctrl->clock_stop_not_supported) {
-- 
2.34.1
