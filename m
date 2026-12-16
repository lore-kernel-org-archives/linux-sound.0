Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465094;
	b=S3cPAhVma4XEllm+k2hOfzS9sKX6DWXyqT18yfJTw07WqC0SJcHSLkd8ubabbNMMF3Fz
	 fPmy/UJdcep7R9I5yAFPEZ+Uw2g+q/XQbT/gHUjdG63kes3gRuKHHQ1c5IabMgx4nl38n
	 P9z6VBQR6Q9Abj20YdyQFctKr4776XLwfUS/wP+cFLxEaKbByCmY3cVoDZyCYWMNbZDcJ
	 kvjrCYGTzfQRY5+DbFJ/8MGX8kSUI6d8+vCfYKHBFODTRUPSIReMocHa2XkUJQsQzTVIC
	 KFKF6E+Bfeoy6MZPfu2zYHuXRPtf+WgmXK0t6j70zED9aRIVubTMzpgjQUbOWkqwRfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7+dkO6ZGuyyfvA/a0wi1Ac3BGE/mTi2MUM1VdQlmMFo=;
	b=SWCee2qHFrG5Fxk3KBnhJql6F+PbXK/CSuX8KPgShc5/riNmhFjhBD1yRlehk/HHo28M
	 gxxqCw1pFgqW+Sn5swQy7+yDAPmyY1aVfRZbpqq+K6CMDqZxmHn4f65FTuat+QDpUbKCh
	 UmKWGWXlAJaZazEzzu/yFxlRnKXugNAB9omV6LSuXxzk31/SyFGQIEkYwdILdeWVWxoN+
	 Kt7NmRfZiaB7tpD7yf8r5MWZuAUvoDI6ThzTX7u7t59+gpxmx5Ity/kerm8Wwr6VeGWGS
	 cnz6Fxje22WTw4VkmFcaJKBjOdCf07TA/lSGVDpZ6ZFvubnut4qe7Mz/LfFgQz0Dorg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQngtSU+;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8421606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 23:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8421606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQngtSU+
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56036ab118dso2787381cf.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 15:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797465093; x=1798069893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+dkO6ZGuyyfvA/a0wi1Ac3BGE/mTi2MUM1VdQlmMFo=;
        b=SQngtSU+21PlSNX2NuBAJLMc+pcKCnYzCndXYtV6sjAMsfa7+fp0ritCe7yAyREMZt
         hssRGCvXzEBxze0FV5etxqnGv72h1Xocu9oW6/jGM7aMcZFSRw9Kpr8PwO61jdC5KxVH
         gVC2REobkUHAD8Hfsox1lqxnCkPG1PvzVlnANOTfVoKBIGwshkEQ/JGZMSFtMrJMsBRW
         HjYZYsMKBcD+9PQH5F8y39BI4hYmRpGu3uTRS6l+7JNQzVf0JLIeFl++aoO/YmETyeOY
         p3kzEykS8oAehSaE2Y8YFiBp6VBtcG4KvEOGa73jYISraTrKl0WxKDwvxB/i2a47wyVE
         KAaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465093; x=1798069893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+dkO6ZGuyyfvA/a0wi1Ac3BGE/mTi2MUM1VdQlmMFo=;
        b=yXk+AXE0J48VBI1BkJ6MfGOUyfgE2npUjJvosvP4x23hvvcZ1eOZ59CjDaWuAffzYM
         KJqFq+V2Sc8JkL2u1C7NupHvxNhwhUT8asoG7CA27d+nmln7zDvUAc/MwkZb2csE/tQH
         XqXxtNojmatzrTSqBPDHlvUBgVbULd76WqMbklRHyawu3aza65QGpYhn0duSNiT8m4BK
         ye7c3fA7bIwiaI+xwlg2jOImWjvBNJKxDX58RD62YYA17BMA15ppAShrb4CT+1vq8uEJ
         uQ6pd8s/Yu8qCaDJ7dJCPcivpRf4n9o1E2PWLMwAWOSj4nl2CLm265uOu5eI6XypMfW3
         oI3g==
X-Gm-Message-State: AB4q+uEB17+hMBw3+Y5tBYONP/cn2SjNKGfPUw4l5CaHRVgOdhJrFs9h
	YcPiW1VeYHY1Ui+0eU3J85zs/gC4rcwMo77ND6o2Bwrp5e+zhfQ6WH3d
X-Gm-Gg: AZFdTZeAYUAD3Ayln9f5YCSCtkhQbONiTEGXufXh2kTncW/CbIwZQPkroC5prN1m5u3
	U5Scy3X4t04bSySSb5KkTdJy5GAhLGpsthHU8Gbo3AceSg+Q+Y4WxzJUO0jVEhTY3WJfckiJ80S
	ddBfkUsXgfUzqrgkiNSkDzzTrVMCQRdAOYn0+z1R92Pp6RtMbnqyhhaWPUZfkBEa1xV56mxPIns
	/JJ/pSke4Nw3HoV3KYG2fys2ZfK3S7Dg7ooS5tXK2uzUk8CWTr2qWspTUr4dV0KxcR9Ai1K2YW5
	wv0YYSYrgu83xkezz6oQA9H4n0osaiL6xMIwM4Jex7lrR8WrCz+hGa6UmpKEnT9E6LjyS8wDafQ
	6Ip2+zyh2smhb7Ec/C0naZgkOMqpusINo5gGypR1WhJY8UGPsCOQYBNZfp/bnzfO+d4RJZilOIO
	+6ti/XFmUAm5nU6mWh1DzSrp98vXA1rF6s6Idm3RBstr0YALccLdhF092sYM4kvTVcSmz6fgDT4
	pDDxlYqLm+Ak3/gj1CqteYUeGYuJlCSjzQtax7TQfgfrRyhw1etWdyD+7mIs0w0uNqrjfie9M97
	o5JPxF0a9QFXMZzTFsA5sv7PHTQiaFMzu+YsCwm4EaVijWCS16urJjCMu8aiOrBiBFMNSEaJEv5
	u8pYorrjv0e6bzOVB3/zg/NatlDhVeOc/fn8JxdxPL3JwM3l2kus=
X-Received: by 2002:ac8:5f09:0:b0:560:1f4d:d469 with SMTP id d75a77b69052e-56048db5059mr30269291cf.38.1797465092838;
        Wed, 16 Dec 2026 15:51:32 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243587327esm30954376d6.45.2026.12.16.15.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:51:32 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH] ALSA: hda: beep: Cancel beep work at disconnect when beep is  disabled
Date: Wed, 16 Dec 2026 23:51:20 +0000
Message-ID: <20261216235127.69506-1-gyf161023@gmail.com>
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

snd_hda_beep_event() queues beep->beep_work for every SND_BELL and
SND_TONE event, whether or not the beep is enabled. The work is
cancelled only in turn_off_beep(), and beep_dev_disconnect() calls that
only when beep->enabled is set. beep_dev_free() then frees the hda_beep
object.

An event that arrives while the beep is disabled, shortly before the
codec is removed, can therefore leave the work pending. It then runs
after the kfree() and reads beep->enabled from freed memory.

Cancel the work in beep_dev_disconnect() regardless of the enabled
state. The input device is already gone at that point, so the work
cannot be queued again.

Fixes: 4c8d695cb9bc ("ALSA: hda: beep: Simplify keep-power-at-enable behavior")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
 sound/hda/common/beep.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/common/beep.c b/sound/hda/common/beep.c
index 4cb21ec9035c..f2a5a7767505 100644
--- a/sound/hda/common/beep.c
+++ b/sound/hda/common/beep.c
@@ -178,6 +178,8 @@ static int beep_dev_disconnect(struct snd_device *device)
 		input_unregister_device(beep->dev);
 	else
 		input_free_device(beep->dev);
+	/* the work may be queued even while the beep is disabled */
+	cancel_work_sync(&beep->beep_work);
 	if (beep->enabled)
 		turn_off_beep(beep);
 	return 0;
-- 
2.34.1

