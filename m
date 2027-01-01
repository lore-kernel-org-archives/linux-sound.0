Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828977;
	b=bR94r/tcQ5AetOEXTKjrabbs/wUK27XBE52+9ZDa0QcGGdEwdRtxiT2Z8wypKQ/ub7rq
	 j1A/+vN1eEY2yZJqwfnsiw1trP8yqqCnHq+ampKGjZZ3E91SM75HMK7Vzj8S94LEbgDsR
	 QXuSuOIPYAoJH+0iuq0IR4T8nD5YH1PV6IL2kEOiCxeEGiUJ7AkvZWWDcIXIdiWFRq+mh
	 OMKI04rcuXwlSqOOXtqT3ZxHKQP4tOZ4A4hYUDdopMRcgEQw3GjaVC6DHh/tocIzOzq93
	 OewjO8c/+L1UFUxPYmDJFI8xi2CguSOF3tQJCkS8h2PQ/pppdPCMi9GWxpw5kpi1UZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5GORlJxiAwV6oj0yNl9hSfzsKXN1+QBuH6FdLaDAFN0=;
	b=udC0o39GW4ANCUFgeBt4HNMhvr4acHTBorhK7C2ENkzdeiumg6cPP3hLgZrWD1idHVx9
	 2GTJeRlBu0JZ8cPxWrsNTq3Bj6KlUAfam6Vn4cjxwmDmzTmnFHNVE9+NHkcYm8W3TQyA6
	 vmSx0KsKj2rW0uYymmy4r208FNW80Zx5pd1O2jo30nxa+YvsMkKNW02fmhpSDvP7ip1B+
	 Ee6x6uBLdSfzvkjkLzJaT8PwnbWdxP4OS+/p5OgHNtz70TgebMN+6JdgLUNCT4bl/9b3g
	 wPsvlJCoGKTW7WPS8w4jDBdEv8zpzroSpSsYCPMruhOT1siNwikv7Fk+SNJJb3xMtOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCVOTG0X;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16418606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 18:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16418606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCVOTG0X
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so55371045e9.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 10:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828976; x=1799433776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5GORlJxiAwV6oj0yNl9hSfzsKXN1+QBuH6FdLaDAFN0=;
        b=BCVOTG0XPGsxDkOJmkodV4IxuYndxHwv78ICUUwJ1bzsZPKHgUUkSFQ0xReUDm8OII
         d2Q1765+hau/XNgIFVVrk1EyjD0tLeKSKlc5b33ShxKYXTcCFnzIHzZ4Z8EXF19IuVM0
         ugPpyL8EX5v8DiZvx7BWoDrqpAHHMBSvlHZ7UAWWhbOotTY0NJWeUonR19TJsEWkyaVG
         QYCWlQPCwnAKNtad3SxvBaueabs0FjFsRLO1IDAgwJgG+2iJzhVnkNulNrAxzn0kl/F7
         xD9fRM/XNlgvTtLZCNa2vNiOGMUAf9h5HZnXtY6I1N4WBd8WiU5JD3N70p6bx9mKcuZj
         +fVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828976; x=1799433776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GORlJxiAwV6oj0yNl9hSfzsKXN1+QBuH6FdLaDAFN0=;
        b=BxGwL0YZZhNGZgxLox3Bjs3xcQhbkyaAp8KJSzA1Xnw5qFr54NIgFe8ebSdsefCjfT
         wjrSTWqNRE1qqVMZm1nJIsjjiQJaHPQCuoE81IUf1BkJV5lrUy0lRTZyFperjgeJ7R1o
         H2PmV2/ZWdd0m2oirHDaAI+ZP49v87rrPMwZclavJU9QFZ0Ly89nGWsiJ5cNmQ6WAnlr
         OPznv0i5r2ihwdWB5oY+bvI/kKfxucwcnnMq+T70Z+pPT1J2xJRiHNlbqE+aWQ0yX76i
         4Iqe/kcnO+JYSgzELhl59w1EBcIsqJgmW9IM9djNw4TlHcpQ0odf+azE24CZEh4AXO/n
         t1Gw==
X-Forwarded-Encrypted: i=1; AL+hErGAi0bt8gsAqWvj1hRRu2HqiUsP7qPv3Jklr9+UtnmuBmz+5pIjCIaGzdvydJH3qOvzyTl5gMISnABPsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uESPqfoD5BgBJWuo5FcGEtANq0tVRnG1cuGVVxSAzx74txjm/mC
	DDUqdT/4RyJcD13VK2QZoXTyyI6HlZJ+NCOY8OJqqIckm7WQWDD+ZZ0=
X-Gm-Gg: AZFdTZf2mIcF+AxS6ZRi4wr8MzVHlpEUJA1L8nsCkNrrpW2j/L/NWkrL2pVg3qGcCXH
	nEE3s8nMausqIsjjqZTaho2zugopArEjWSJgPBByMFiRMXTzt0FSNA/7VPrpIMdWkiWWfJNIeEI
	DVx9lPsy0gsyF/F1Y08fJ4Fsv+pQyqBTWTf8eFlQyqflb3SQLkOSGOtZagnqI+ZmEV2d8SMd0j7
	AFkt5dIq9WnUEDWWEGEye5frlRxIlFIlRCcZ6M2Omxe/Hwa7Z6NqKgcGUcfAF6VsLoehf6G7yFo
	A3ZmJbL6z2+vFeJrxXQl3X1lf7b7U2Y3Bbjm8nH7qtriEq6IAJ8z19p0o4F2gisVuP9iQSGhDYa
	ZXdGm2IGvUGRF21b5xwuOybRyeKIs1TEPJSKSJCOpzV43ooKSYH++MXyrY7J02daBivzpID7U58
	smWZyJPZV8CczLYOEVfVTeK+qK7MJmHkkE1QxYRHoUww2s9N13jz8q+vRFYAJwNaGALKamasIXU
	wZ865dPQq9PsWI/f2SW2PhCyKRUv+pKgVb6567sZa/HmMVE0hwQYfD9vvsZvtrywNBCCEpUQzny
	UJW1uunK0fuN5W/puA8bhhmEBIkBpvxQyiLTwjAecA1dUn9QWCXRT/8lgKsbp+JqvuAQrtjQgOh
	KSuUI33C4peCIjWqyYg==
X-Received: by 2002:a05:600c:4f47:b0:4bd:bed9:22b5 with SMTP id 5b1f17b1804b1-4bdcf8d0815mr568186365e9.23.1798828975527;
        Fri, 01 Jan 2027 10:42:55 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1331873765e9.8.2027.01.01.10.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:42:55 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 1/2] soundwire: qcom: quiesce controller IRQs before bus deletion
Date: Fri,  1 Jan 2027 19:42:38 +0100
Message-ID: <20270101184239.41819-2-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101184239.41819-1-nicola084@gmail.com>
References: <20270101184239.41819-1-nicola084@gmail.com>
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

qcom_swrm_remove() and the err_master_add error path in
qcom_swrm_probe() call sdw_bus_master_delete() without first disabling
the controller IRQ.  While the bus is being torn down,
qcom_swrm_irq_handler() can continue enumerating peripherals and call
sdw_slave_add(), producing duplicate sysfs entries (-EEXIST) on a
Samsung Galaxy Book4 Edge 14" (X1E80100).

Disable ctrl->irq (and ctrl->wake_irq if enabled) before calling
sdw_bus_master_delete() in both paths.

Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---

Note: root-cause analysis and patch drafting were assisted by an AI
coding agent under my direction; I reviewed the changes and tested them
on Samsung Galaxy Book4 Edge 14" (X1E80100) hardware and compile-tested
against mainline 4282ca8931bb (W=1).
 drivers/soundwire/qcom.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index e48baf0..4ff7004 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2130,6 +2130,11 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	return 0;
 
 err_master_add:
+	if (!irqd_irq_disabled(irq_get_irq_data(ctrl->irq)))
+		disable_irq(ctrl->irq);
+	if (ctrl->wake_irq > 0 &&
+	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+		disable_irq(ctrl->wake_irq);
 	sdw_bus_master_delete(&ctrl->bus);
 err_clk:
 	/* tear down cross-link + mask peer IRQs before devres frees us */
@@ -2160,6 +2165,11 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	}
 
 	pm_runtime_get_sync(&pdev->dev);
+	if (!irqd_irq_disabled(irq_get_irq_data(ctrl->irq)))
+		disable_irq(ctrl->irq);
+	if (ctrl->wake_irq > 0 &&
+	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+		disable_irq(ctrl->wake_irq);
 	/* delete bus before dropping peer_ctrl; in-flight ops deref it */
 	sdw_bus_master_delete(&ctrl->bus);
 
-- 
2.56.1

