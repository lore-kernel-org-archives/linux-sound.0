Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615151;
	b=xv7aF+5KX0OYBxtffhbyMzYSOSLN8HASRJ63rlABAnPKobXk9bdhi2xOEqfYuCtz//wq
	 +uvuLuDxs9tYwuiTtGQr2M4zFnHvUPsuNrB50gy8P4EZDd2TKaEqO86spnrzuOf8vY5Im
	 2vavzdzSoM87ON00N1yS8Z/+CgytRJEOT2Hwi49Vzo7SBBUYLsE3yPzLlFc8RrnwviIgZ
	 /Fw9TvdQZVtDLfMHV0r5iIhktPJz3z1Lnb9DimOBb0i0oz87kiEMYE9s83VChZ1mumFHX
	 ThvpflD+RzIdLsDmuZk1we2Yi+4EYiiETCWgIn+zyz9Q+OiQmPEELs9tgcG255U1TeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615151;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=K47b/xomHaW+2xeyxFNHrmAS4EWRWjAFLEa1/qoGU38=;
	b=sMOnv7Md8Df+gjeauJN36Mmj4L5BeW+rGhbszN5zdWC3qExwq7Z2UAQBXF4VR4mvUpGD
	 HBR3Zl0tvSIQNJNJ4+Z9i51+/f2HXss1HbdMoTu7J97fgk0IhvHhyQ1cNYOJn6RQCkkpw
	 Xg6QGsvWEZiL49Z2mDL/Kqf4ywTlxYaPPc9f8U+nKuETf38Scl8A+JHUsaOFl8HMxsqVw
	 bHqs+6qh1imkdIh166yBDZyTuOpXq2EnPKyx8re7iKGJQ6WobSCgNBSYREUF8A+GLu6YJ
	 BB8yhdbeikpdJBDsmGQzK/i9pXhJQAqQTJbzN8BoDn6RoPCRssVn3BlJGOhef/YWShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MUaPCGK6;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5967B606A31F;
	Wed, 30 Dec 2026 07:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5967B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MUaPCGK6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=K4
	7b/xomHaW+2xeyxFNHrmAS4EWRWjAFLEa1/qoGU38=; b=MUaPCGK6DXQsriYztB
	doa5L81XFB0t86dUOWPOLSgiSqCxC7NyFfEq/KlY0G6zhlTFhYsthLm2Bwxg5zkD
	B5+9sXcH2DDdJdOqi4yGp2DUHkKY7a7O8gXOhVG1aPKvNPr/x2MTkyDrx0P8/0PH
	UOCeNvuzlF+hHDiceAhk6WHRQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3NysMsDRr7HEVSQ--.4736S2;
	Wed, 30 Dec 2026 15:17:33 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda/cs35l41: Skip device link and clean up on bind error
Date: Wed, 30 Dec 2026 15:17:32 +0800
Message-ID: <20261230071732.2572505-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3NysMsDRr7HEVSQ--.4736S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrWDJF4kJF15Zry8AF4UXFb_yoW8Zw17pr
	4rWayrGrn8tFs2yF1DAr1xWa48uryrWFs8Xw4jk3W8Cr4fKryFyw12qF13KF4UXrWvgw1a
	qF9xXr93XFyUtr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jz4E_UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q0XZ2s0sA091AAA3b

cs35l41_hda_bind() ignores the return value of
cs35l41_create_controls() until the end of the function. On failure
(-ENOMEM or duplicate control name), it still sets component callbacks
and ACPI fields, calls device_link_add() with DL_FLAG_STATELESS, logs
that binding succeeded, and returns the error.

component_bind() leaves component->bound false when ->bind() fails, so
cs35l41_hda_unbind() never runs. The stateless device link stays
attached until device unregistration, enforcing stale suspend/resume
order. comp keeps playback and ACPI hooks, and cs35l41->codec keeps a
pointer that may later be torn down.

Check cs35l41_create_controls() right away. Clear comp and
cs35l41->codec before unlocking fw_mutex and returning the error.
cs35l41_create_controls() already removes any controls it added.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 47ceabd99a28 ("ALSA: hda: cs35l41: Support Firmware switching and reloading")
Fixes: 7cf5ce66dfda ("ALSA: hda: cs35l41: Add device_link between HDA and cs35l41_hda")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index 919630c11018..4fd404e7f183 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -1477,6 +1477,12 @@ static int cs35l41_hda_bind(struct device *dev, struct device *master, void *mas
 	}
 
 	ret = cs35l41_create_controls(cs35l41);
+	if (ret) {
+		memset(comp, 0, sizeof(*comp));
+		cs35l41->codec = NULL;
+		mutex_unlock(&cs35l41->fw_mutex);
+		return ret;
+	}
 
 	comp->playback_hook = cs35l41_hda_playback_hook;
 	comp->pre_playback_hook = cs35l41_hda_pre_playback_hook;
-- 
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

