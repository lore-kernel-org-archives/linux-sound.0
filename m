Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797997259;
	b=n3UCVlrcC+mn1jMq/nYmJ9H2cL6kxiQcfarTPJdjO3TowJKqQk1jikD6CMf5Cxqpj0C6
	 iwAY20BvqNmXspyF3baBR55JvM+7kqPau1bSvCxmJEvHIPgTY785bVRIUfPci7wDkiOw8
	 +N36IbyErdxhRg/0taj81F4D+gJFBUmgCSAvx1sLwOpNSOF3U7sI8tb29CnGXrVTo/j86
	 KBb4nwKbDoI2/ZfaItk8KW3Z6kFBiPe+NRQ9w09UtCSu1pAJspopDrU22lpnV61qPWsXu
	 qsQcpxzn88/f7UMK4+rTgKoVqJNjLXEbTq9ehQqybwHYH4VEMgSQUYF2kQfpwebyXHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997259;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K5pcR8uSSS0aCxAJEPpmpSrrYMG7MvtMSI295AF0JN0=;
	b=Xj8mMfEByoSW5jdveiQyWIUY7w5IVcEL9wmINh0aOHPAWqh/tJ9uNVVEcsr3BjAINtyd
	 f4+Mu23q8+YBHjpIWMbpYjAcS37C0qWkG0nfYUFtcDv1xoIHyymAKHgvCFA9s/hhWzoUU
	 v1rnF4xt+r6JrX1beFUL/sQJojaw6XRgzPb+Vc5hzz5fJ9YmxlcgBcm0ft9akCw5U6ZDz
	 3vUkKl750gQULQopzWo8AXjvwAuF6cTCbjLOS1seJomr/V8shqz/wbUvF5Ambp/SKgUwr
	 Fwml9ckPBvdaNAiMiNRG43zjvgN3tOhjAL7Z8dXMElIb972f1JxOmQmTv9mGv6O2YGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdWUMO2+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9CF606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 03:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdWUMO2+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797997258;
	b=llprsK/MX2DmrZvKS1Ou4gDJi+xytDpapQqFF1iXyMBG3NzfDQz+4wrSSK0bkzF+M4A0
	 JxPfHob+OoFZOrsMvaPNuUv/HpRZJ+v3u+o/iGMyMFxCT5/azbdYGu3PpqDyQKY3yDPzv
	 Cj0gpiu/jzyEcKd/4YImnaCX4NvjH2GOD9OifzDNQq13wrZxOo/d5g6ZUJVUBq48Nl3VA
	 OSE9K6J7ui+P3x94APpBaV9g43ICrNy4uq/9C7RMtYmPJ+35ds3SoVsRRfV+t/xweoMi9
	 5tAa2sSh1I2cdJ3A5R0T1jqi0+iNiV+2cwm1j+0OiyPwjnfOhbKu2+cNS/kia4B4CdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797997258;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K5pcR8uSSS0aCxAJEPpmpSrrYMG7MvtMSI295AF0JN0=;
	b=eYPctKQ8oIZWDQGHNhUYw2Jgd0JcTp/UQ4pxGfW0srld9Ef1AzJTcyLGcJ4kMRrx3f9r
	 eEkJz4FsmYxXVPZS9NStJqVX6fz01TxlJzGGaE5yz/Telw07vfbWabIEXhbx0Rc67a2B0
	 U283io9z5NY6jEjnLGGn1rEQZ1lGvjAVSmDFC4+kT77REKk2rbGV3o5YIXf+/X2HRHMc2
	 3nnG/VCNNLtPXVC3LEDLL92GNHoROkDREVEM12wWhuiQUel81R53bl/L7VrGEmTKz3vnZ
	 zifgEXWkkrrAyKYz7zfSGousUutkp3jdwDCxv+eQBK1BoqunXw4bjmkDzyD51JOZFyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 706551F000DC;
	Wed, 23 Dec 2026 03:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997258;
	bh=K5pcR8uSSS0aCxAJEPpmpSrrYMG7MvtMSI295AF0JN0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RdWUMO2+g4kkP3cjmA9tPeYg5oBc/TYioKe3r7rnKvWa7eVrYPJjJyYqSQ2Y7OV7t
	 eSxoW2CLfDmjU7/7RhdcS81uSUUk/ZcW2vt6Dk96HLP/E3WNhMoQlXurAsccLFMWNE
	 OIhNlB3QYmSjFlpBzl3uset+Y6Swi0X5qeE1FS5F5qMBcFhJAZthZesVtVQSjfLZuY
	 u/6OWi63NhE+9TfQyd3B4DQnAnJvcOHQ9XP/v/Z+qkHwu8WjwAWKwXlkUbj/urFzwM
	 mef/+tV2XRnSuXq50mPmsbW1iFNgKBnJl7S16JrLCniivw1H1pGxroa1pC5Ehap+Q4
	 jf5jl+HjGNrYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C63A656D83;
	Wed, 23 Dec 2026 03:40:57 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 22 Dec 2026 21:40:58 -0600
Subject: [PATCH] ALSA: asihpi: Clear stream buffer before HPI_ISTREAM_READ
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
Message-Id: <20261222-kbug-l2913-v1-1-f9daa62bfbe2@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAMlCK2sC/yXMTQ5AMBBA4avIrDXRIf6uIhZag0GQVkUi7q5Yf
 ov3LrBkmCyUwQWGDra8Lh4yDEAPzdKT4NYbMMJUIqKYlOvFjIWMBTUyi3Si2jzW4IPNUMfnN6v
 q39apkfT+HuC+H1js6YtuAAAA
X-Change-ID: 20261222-kbug-l2913-ea170c4bd83c
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797997257; l=1402;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=w/QFXTWTtL38xAJROsieQRdGFIIravl1Go/XO4V5rWQ=;
 b=pLqiEuOewNlk2+uvXEYGDLJHqX4OAry9F4X6uoJqFjFAiuYbmykHwjbF+jrvBgMDqAS14mVbs
 pCsraOMda65AWSc80RZwDtigARfWYaqmqVt+QK21qI+IzB28S2wgzoV
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

For HPI_ISTREAM_READ, asihpi_hpi_ioctl() copies the requested size from
the vmalloc'ed stream buffer to user space even when the read fails and
nothing was written to it, leaking uninitialized or stale data. Clear
the buffer first.

Found by a static analysis tool.

Fixes: 719f82d3987a ("ALSA: Add support of AudioScience ASI boards")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  sound/pci/asihpi/hpioctl.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 sound/pci/asihpi/hpioctl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/pci/asihpi/hpioctl.c b/sound/pci/asihpi/hpioctl.c
index ec2da792e1c8..81cc71437015 100644
--- a/sound/pci/asihpi/hpioctl.c
+++ b/sound/pci/asihpi/hpioctl.c
@@ -262,6 +262,9 @@ long asihpi_hpi_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 					size);
 		}
 
+		if (size && wrflag == 1)
+			memset(pa->p_buffer, 0, size);
+
 		hpi_send_recv_f(&hm->m0, &hr->r0, file);
 
 		if (size && (wrflag == 1)) {

---
base-commit: 48f4c2276a92de7f89ecd1dd1c6609bd20658ed3
change-id: 20261222-kbug-l2913-ea170c4bd83c

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


