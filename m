Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130953;
	b=jcVs583WrBxuxLc1ze0YRj8xnyvzcNaTmwvi88hLbAqQKMsMvAF7OIiHT7ijtRyYJOhz
	 wf0K+yD9JxPE8v0N+B3Ou2bhcnlJRHfAtv9S3xUtCaAlbz2BI60gFPRtGvIkYjLcp0tKu
	 vjlyUGkaQuzxHYPPvZqC8vpUMmr1c56k9rXflBhrfpgzCHslw3ezkwhY4rTMHvwE3yTQl
	 N9gvuEAUyxyT2bpX3cxgXrIbcsAR4bDttFk6Aj2kAh3JleWVU66IEkaC2KCHzh4dnQW4e
	 YbkiKsX16eY61v1OXDw1Wgyp68hwX4vbL+PsFIMFXQDwZhNH3/HN8FoIaixz7KCQgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type;
	bh=bx0Mqheqlib8uUZSEMU5QPSWY9fFgv3kVt0KC+pcEHo=;
	b=NG8/g+YKXQFHqPvDln5bQx109wlE+2EL1IPKVmj7vilfJIAI4Hmw44E353Ma8uuP+Ook
	 mQ9SkViM4IzrGajiWh6aGTWjgewYSR/ONlLveMsDEXQhL6X++4mZcYua550ae0VbDPshD
	 MFyukQgC28XP2m166SjkCpe1+WQID5INIlbNXyrq+du5siWwPifsB2JHSJpo3GUfMYeOI
	 SSO35WcdIodZAV9hp5RhVIonJctu5TVCQ1LjZ+RrUQTR1N57KoiJRhhdgnHcM61hC8LQG
	 35wWZsRDdhae+18aawgy/215Vo/eFkhdQNu7dSl2shIcjhwq3UKGwc20lhWmD+CmhAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=ZKk8WS09;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177D6606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 13:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=ZKk8WS09
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so10864415e9.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 05:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130951; x=1796735751; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bx0Mqheqlib8uUZSEMU5QPSWY9fFgv3kVt0KC+pcEHo=;
        b=ZKk8WS09rgg30SdRAFJqjHrdRLKPRhXowvGjbUhLXuivr7tUDjuzCdL6hhSpI6tDfN
         fLC9thMtuoMBv/NEDSpX3VPePQidTaiha9ZzB7eaEMJ87PY8LMd5G6b6btuZU1UCU/tB
         kPCPVMVTfIL+FjJu0WPbCGt/Q/pLW+z7HnCA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130951; x=1796735751;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bx0Mqheqlib8uUZSEMU5QPSWY9fFgv3kVt0KC+pcEHo=;
        b=RTScGLOvgIgtCBGEV2ClRDCNAHgOBoPDQhWuQFsLZhOWNbWAjwWILTfY/fSNf45jpj
         blkxNX3OQ5zSX5bXPy5ZdZNytTxsIi3lte3VepGAAXaMbO8eL5KulSsjRcxecjk9f2Hj
         mxczV+dCtDudhHVkZEto2mMAu0k8NSRyUXhjNB6mfL+fNfWrFPnDEeuxiFW6BV1I4t5b
         Jr3kaicAzKDdNGCSWDEhJ7R1F9PzHxmqa1YArwoDv8TZEOQPL+A2B93ZcU/HPjmpO45u
         xKprst278baOkv2cAJzOg7uNejPPTyThllLfN+85jrakMY56tmwIKfRd/bZtuduQ0Qzy
         Mj9A==
X-Forwarded-Encrypted: i=1; AL+hErG9QMsSvYjDNgP7cNKXBKaqtMRN1rpUcFqyVfwUYpYykP3W4GjtetA1fo8/JwuO7VpNHC7yNJdf39TJXg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2r8nf11ko6yq2YKsVpJz+EfXJPAe1G74WbamKac4v1zFMH57Y
	il7jLzaA0YRFyIzI0h3bfktR+RAyHhddGNlsn5SxHOBBRplApyFrPMm8UFeNH7e3kPN42Y2RCAm
	Po1A9j4IRfqmU1jwnQUkX+m85NzWLMwezCWBO0eNNF3tObkMGacVEZwOdSQ==
X-Gm-Gg: AZFdTZfiWBv/5XkxD6QwZL55BhdgMmnlTQIS2+f646DrGDS1g8shWqvQKZ2Zp3C/9Iz
	jDZOu1qJRRZMxzG9+nU5xZoVFy1KxD7Q0qvc9XoK8c1hg8yoDKpnOjRUaTIIrLovJwSLC1dbCN6
	I1MKVtwM6ftz11/YXlPbpHUqUpEmumqjHV4yqlEh1YxH4vZ/y/5os0cHZGTbZbJlC/rxEaZs+2P
	/bN0De/INAaXQM66ByEA71ClQ59W+sMoLogVKcQX0dW9wkzc3RbQ6R4tRlNfYCsDgq9qndP4Lv3
	ViWsGli/rkGPZg1gZzCDClQPsRvNU+ql4q2xGMiEQYr39Q6n2fEQQi3cVK9Yxh+85ixVXvQi/Li
	Pq+nn4vt8jAWb/SD3uYTajegC3VhEjP8oKqCf3Y1CE4fD5M/Os81nABeF+VsI59T0KtuWmXIM96
	CmIeJtDtczIyXnURB5qYoKIMNhQO+JU1gc0QFsfhaSxdrzIDTh9huumNL58n+b2xfRbdHo8sYn3
	pdB6t865EeDAcC7nSdygA2+ZDEMKmZc/w3kMPlevUZ5udLmQJxTo1bQKqOynlPjDO5zJvMgzSCx
	Iz4jfGkr873LrSGgYVLZKKlbSlyGQK2BA9/zBE4ECcV7FdAUQV4Mm1NEL607Vw==
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr746646805e9.3.1796130951453;
        Tue, 01 Dec 2026 05:15:51 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1133656765e9.10.2026.12.01.05.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:15:51 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] ASoC: qcom: q6afe: do not report the unvote response as unknown
Date: Tue,  1 Dec 2026 14:15:47 +0100
Message-ID: <20261201131548.161908-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

q6afe_unvote_lpass_core_hw() sends
AFE_CMD_REMOTE_LPASS_CORE_HW_DEVOTE_REQUEST and does not wait for the
answer. The DSP acknowledges the request with a basic response, which
the callback does not expect, so every unvote logs

  qcom-q6afe aprsvc:service:4:4: Unknown cmd 0x100f6

This happens each time an LPASS codec macro is runtime suspended, that
is after every use of the codec path.

Accept the response and ignore it. A failed unvote is still reported
through the status check above the switch.

Fixes: 55e07531d922 ("ASoC: q6dsp: q6afe: add lpass hw voting support")
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/qcom/qdsp6/q6afe.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe.c b/sound/soc/qcom/qdsp6/q6afe.c
index 4f7b706c77b5..4b2620cb9c4a 100644
--- a/sound/soc/qcom/qdsp6/q6afe.c
+++ b/sound/soc/qcom/qdsp6/q6afe.c
@@ -1038,6 +1038,9 @@ static int q6afe_callback(struct apr_device *adev, const struct apr_resp_pkt *da
 				wake_up(&afe->wait);
 			}
 			break;
+		case AFE_CMD_REMOTE_LPASS_CORE_HW_DEVOTE_REQUEST:
+			/* nobody waits for the unvote to be acknowledged */
+			break;
 		default:
 			dev_err(afe->dev, "Unknown cmd 0x%x\n",	res->opcode);
 			break;
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
