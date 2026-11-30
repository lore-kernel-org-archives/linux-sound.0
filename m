Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045295;
	b=oMJbOduTafzuzcjMLDdTtG0M3AsOytHe1GDA/v1Pujff313ibv9TREu7fiuBUvQ5Stpq
	 cQq60LzVsYCj8EkpqcnfAIeaRZBvFh+EtCw1KwbGapV/e4uL1n2aYscYlpdXoIpl910cw
	 EcjTQZv3fd35fb0TSIZory1xAGKjAFozxHGys44N504lXoh5ZFoRpMxZ1bE1kahQMQGzu
	 Qn4hMZAob3v89igGjk9mzNlB48y//ZktbKYM2Rc6YwAkUaoYgEckMQXELgmWCNfFOqWUs
	 aXpW4NR/+jJuDVRKLp9CBdt4DDESrzyB9huk//OWP4OYgsdRR+AaZSH/Kq40ah5DJ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fK0ytGQ7SP4Lui7ldzIPYdpMYayAiIzwIH/ogQU7EQ0=;
	b=YZ6hPW3ZNapDd0R0SFaOjg0pQeWarPT+yLviWEcE8Afy+lLHr1OWQROmwMndkr818SUt
	 WgCCMeEQ/UPAyRsXfXdLe/6bZGZSO1fGxu0adQOk/Un0aK5QWFwbj+HDGlVHmdXA0MtGk
	 Pa3MCQT3H7auFLApP1f1SQ1XaKrUsOQwr0JpkaWhylwLGUuNeb1Wwlz+yvFDbEVDLqhiC
	 tkG3gYvocndFbh8qQOXB/47jqzchynS5pYJL/SnO/naTvrhHq/kWPU89mFmRAxehDv2NN
	 ihVJfb7gZG/u2ld9m38J86Xi5umzi4svfby5NAmMETx4TS+My3Z9FCf+EnEN7NMEQ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsnoLQSY;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9055606A329
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9055606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsnoLQSY
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-170135e43c7so2492759c88.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045294; x=1796650094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fK0ytGQ7SP4Lui7ldzIPYdpMYayAiIzwIH/ogQU7EQ0=;
        b=fsnoLQSYz+Nyac83ET+rQX+13G5JNPIKiE6W7O+NkPYZuwJ2XteY6GydBIa2HWandP
         J7CIL/AhaQSKTf82QPQGYp0u1CGQ+xtPBtflCNyDQn/lmSxjVwJylWmemybj+FJHM5j5
         oCpc7nnyamX5XVMi4eAWzA9lqcC+RDTFvVnE6jUBCbyO8BbrV8IhzgCqZsdzJMAcBVDA
         1HL6858MC7GjGUXJsJnuzMYI7gM/CiFZgFjek9L7aL8QCFBQFnV2ws1BhU0Uc7it2qmE
         A5P1sgcPSk9iRDVBiutIAi1H09yHOrcmCUMR/UFqhSud1nBru1m/oQ4X769gS/IxHr2Y
         dgIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045294; x=1796650094;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fK0ytGQ7SP4Lui7ldzIPYdpMYayAiIzwIH/ogQU7EQ0=;
        b=uvm1ALr2v/ZaG/D1VUBcDQz7N5gGbiJoDhoxNGyNgbgPL/T/trmwwuXCKPMjfM/1Ly
         fRE3Ip+TxWcU38NCQ2SXtMj4dSSid8zitLo6fnuPe6C84RHNx/lYauMDlkrp7f/2qGz6
         +pv0jNGSAaJOnWbjI+HNWDCzfKxY/gfYtjnsmc9cr1Vv/U5jy7uyr/t8Fu7zbLdX0AFk
         ggdDo/BW3O3wWE/7RWZcOSRWiHUYlJsfWs/tSCyAjHaDSPK7cgUeqW7vSljDzN1fvj1h
         W7+knROqPZpMTAzBPRZ9eK5OdbwFGehctvegkYMRbunBEhQOJ6FjeP3ATtVf3uc2iIEF
         8gIQ==
X-Forwarded-Encrypted: i=1; AL+hErFbus4Iifbf8ooMxVwA1Mg//nxVzvPzONekx3tYMPG9za07/Euw5HTuuDpmO4Ay/sowoKkV/BAYYwIVZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+UG7LdqWYUVvJ1wuGFyR7k8eaiVSOOE8ZIASlxSjQxgJ1QHFXp
	mx6inmsDbAXo7GHvzTD1o618yVnP1Uqcr027Tot4pwfdJi8SfMDRwbKo
X-Gm-Gg: AZFdTZeEdKMZqTeGgSxts+2rc1EaQvwM2CuNaPZuDq2hCnNUeoaY2n/+GohQOwBQgtC
	fsgpLvXTUqEtJYyjFqvax9tvSobPkGpvWlYQ+PrexA52fzmqk48z8rUyXItpqs4eL3eBZUgpk5F
	5kTyGKHbuYzV4yDxVV92WB6WKBRuauEUXRYG+vzV/a9xkOLJFxpaevfk/fQGlJevYIyiKzpvpYx
	0j+DFpfgGeNSNl/3uuChbyGURKJxbZkcDP4lTaATH20Px87lqlCkx4+xPpFmUvU7vipfE+B6750
	u1nTvI6IHcq5/If98cuwufLGNEQYpM9c8ieifr1D/Tw8ZIawz1+RIZfey0OV2y7d3yer0v3Xtlz
	pESvnfmO3Fn7T6zmAmg8nsdB1LAaKP3Dq/QVNF0U+IA7COpyqa815v30m2S2B7wOud8UIPqgRTz
	cupQ4nC/FZdMf6ZfbjeGUTyOU8HFgPTpfybPdcqC3pqS4nBm6qStuwnGCJFrle9uOj6b7S865yA
	BnO7SruG4djw9IpuH5rA1Wl3tRIf7iXrW+f08pVslQDYrt+ObdTsl2DHAKBQS1WXonvDbv4/A+f
	GKJ9OSHhyDluggA9zXIn7bDijLRsqc9R6ZlFVr+YTzLfhdux90sQ/ur8E7nTB4Hw+iIDOAt55hd
	tKk80osyYVM2vok+kZphDKzGmXL+4CrmVyLBdW/KHse/K+xEF
X-Received: by 2002:a05:7022:7f12:b0:1b5:4dff:8b67 with SMTP id a92af1059eb24-1b5568eeba1mr32181334c88.29.1796045293755;
        Mon, 30 Nov 2026 05:28:13 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm87009468c88.13.2026.11.30.05.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:28:13 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: rt5645: stop timer and delayed works on probe error
Date: Mon, 30 Nov 2026 21:28:08 +0800
Message-Id: <20261130132808.2078478-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

rt5645_i2c_probe() requests the threaded IRQ before calling
devm_snd_soc_register_component().  If component registration fails,
err_irq calls free_irq() without cancelling rt5645->jack_detect_work,
which the IRQ handler may already have queued to run 250 ms later after
devres frees rt5645.

Match rt5645_i2c_remove() in err_irq: shut down btn_check_timer and
cancel jack_detect_work and rcclock_work after free_irq() so no timer or
delayed work remains active when probe returns an error.

Fixes: cd6e82b814ca ("ASoC: rt5645: Add the workqueue of the jack detect function for the debouncing")
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Based on v7.4-rc5 (fe6ff8d5d675).

Tested in QEMU x86_64 (KASAN + PROVE_LOCKING) using a virtual I2C adapter
and a virtual IRQ controller (no physical rt5645 hardware).  Failing
devm_snd_soc_register_component() via failslab while an IRQ fires queues
jack_detect_work, which runs after devres frees rt5645: unpatched hits
a KASAN slab-use-after-free in __run_timer_base on the first of 10/10
fault-injected iterations (single-shot KASAN); with this patch, 10/10
iterations complete and unload cleanly with 0 KASAN reports.

Note that only jack_detect_work was dynamically reproduced on this probe
failure path; btn_check_timer and rcclock_work are not armed while
rt5645->component is NULL and are torn down here to stay symmetric with
rt5645_i2c_remove() and prevent timer/work rearming across teardown.

Build-tested on x86_64 and arm64 with W=1 (0 warnings).  Not tested on
physical hardware.

AI assistance: Claude (Anthropic) helped with the analysis, the QEMU test
harness, and drafting the patch and changelog.  I reviewed the root cause,
teardown order, test results, and the final patch.

 sound/soc/codecs/rt5645.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/rt5645.c b/sound/soc/codecs/rt5645.c
index e14b66d3118d..dbbd12e637e7 100644
--- a/sound/soc/codecs/rt5645.c
+++ b/sound/soc/codecs/rt5645.c
@@ -4282,6 +4282,9 @@ static int rt5645_i2c_probe(struct i2c_client *i2c)
 err_irq:
 	if (rt5645->i2c->irq)
 		free_irq(rt5645->i2c->irq, rt5645);
+	timer_shutdown_sync(&rt5645->btn_check_timer);
+	cancel_delayed_work_sync(&rt5645->jack_detect_work);
+	cancel_delayed_work_sync(&rt5645->rcclock_work);
 err_enable:
 	regulator_bulk_disable(ARRAY_SIZE(rt5645->supplies), rt5645->supplies);
 	return ret;
-- 
2.34.1

