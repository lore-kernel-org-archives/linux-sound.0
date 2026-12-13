Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174033;
	b=niI9nxYAvKvYg/ugD1j/5aJqDPekSGuy8zCWkjDNB5i+AWAev4HlqLz3s/ghlwD8iq8e
	 YmXVg10K1sg+388ZCggMR38KQWAuAwJsy3/88hqRW8emIyKmbNixOJBe+JVJMnF/1/7B0
	 4W0egWz5C+ZPayHd78fC8o4V3eidTFy3n1L0DkzhOsCZa0xzGmhOjYkwpCg5RdB4I6mZX
	 tYt2uXubTS0G0/UE3eJBQ4M3QzfYcJ6CZclieJ1ijdkjbqIp/O2QO2Vi5dbjLUowWQY9d
	 IB2TEPGs/pBm7afSghST4x04thqR9Hw+VbWClFy8edrDKX0+7t1tYdBAzYrqbQWGYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Tv0OkKFuR+GJZOwuHmA10dxHy+wzyPfrcHyawHGyHpc=;
	b=lisN7sfgqzgdlKxCsLXGXEEIDpEbOklDivgIldklFyPVNP7OCi4TuKX0J/MDtPIc7OEj
	 ur5gf6FqSOsGVvypbPbc/KIIx7aFqxkHtE5biIgmhUkCXv8GC9GWrfBprbJb5DeRWIliX
	 9B5RhNyVJXEiAxM6jg/eXX5XT3bCoNSRiR8BdrzDOxCknkRgbBd9juCV52Q0FbcMd2xHv
	 vRqxbRMy0z2g8w3e9K118oRzXARHQiUbvEobpGi0pYceY/CXSwm4/w8Wo7XiQBRkecQne
	 b10qx7OpSvXE+l69bu+CVmrrCfAJTHQ4BhRA0ksqAkN0UUTuC04U2s7OOgiELBXtlkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=czCqnI34;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205C5606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 15:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=czCqnI34
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso3669899eec.1
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 07:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174032; x=1797778832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tv0OkKFuR+GJZOwuHmA10dxHy+wzyPfrcHyawHGyHpc=;
        b=czCqnI342amSD/6s92fnws0MkxQ1jfU0Mu2xTHNt+6Ptqm7XmAo9yuon/XxBg4Iv8N
         WR1l8gxtd8g958a4HprLleGxgCsf2DIMIbBmqpCuvMx416DbtPraXAhUxxIBGpbXjN5g
         vhWXlUfvJeCqIWhZgzkKlG6dDr6VdeWouZd4KZUxgyt91tP8ncmaMmErpjbSikKkklyy
         9gKXcS/OnC4pe6eV7oZ5RhgBR7Fqx9Fstwgnlvd0f0q1wiwaZbG8V1nsG8DmWxYrxfOo
         LDsvabtSZkRKMgeYm5+h7T0p58i/GOXBgAvViJExrZOPyNYq9opNTHrw1iCWpg/0v0Y+
         TgWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174032; x=1797778832;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv0OkKFuR+GJZOwuHmA10dxHy+wzyPfrcHyawHGyHpc=;
        b=UatepP9rRLT96KNNBHetl4Avv47U0DrhFq7oj+mfK1DRwOEushnuPX7EdOpbNYtCWl
         N6DOCMQNEAr/+Qa0FLhYsZnaVAvPWIMa+p48eUzsJ1THSUvTFBEfaPOHrbFmy2kHqgNp
         7tl2Po5HmRclFpKo9qbClzDk7ibY3iLBSC7SrZSf1gW+ArAsXzb+9DamzWwgiTRkCJrG
         OvonEEQPbc7G61S9Y2Sq0pIZWG63vdGcXwx2pErNg/+f5puvsLF5/TV186OgHLQ2y0Nz
         bXsMgdjHVjgf932OlylpW9yvdH6CQ1y+tgBnAxvOrRVKNN358KznGISB17NxoiBs0Vx+
         G4Bw==
X-Gm-Message-State: AB4q+uEeH+u4aPOdRvWrmCm96yiN+s7jRkNskYk25dIpQMz051YuT8m6
	KA/XeeOusDjLzRWeTI5+xJv6nMR9cWJmolN7KfO58Q2BwVOT9wvjCifj
X-Gm-Gg: AZFdTZddMoEpUdp0m4qWVWi2gGxCDDGgC06fQdXpvfwCDI/QhaDJjU0vn4hKTwDeIXE
	GgPfBp8UTWGGkGTY+AT3qkXLh7F1OiVcclSJt+j/pAWJR2uJAocYjJN/IKWQbposSutOTp+/W42
	RliFAXnKwHEyrdO4Cf8W+atTwoxmx4HtF8qz36ejXjxwfJqR5aTRM21Iiox7+H5E08HRCBcp5Cb
	+xWypgL6pYdjh9EK7G6cPoo55LFXRUSuUvwMOszofs04CiyneuF2iA4FYPbZedMH086sqYjorPK
	Qxm29hBg+69mX3JaNED6XvbnSj+OPv/Zc1xU5lwyEcyiaRcg8bPpdiGV8d1cVaiSUMomq98S25L
	/nDgc0Qgo62Jl39BoDt/ghIDjij6UK0VmBcMqgXA0sjzp0uvPIpsO54XTboCr4eHnQvM7WsAuQD
	R+MXHVe+6GqN1Ur0g/wJDijIVmkqCShYTI3qFupjs8QygoqJkuvlqPuVd/SmvPOjE1NPiTXXRS3
	8isA2dX0LEC1NVZ1Xe+W8053eQVBEB4oVuy5yJ+YYC4SeFlcemo+4XkEh0Z7/oiQ0F20XF/mfJe
	2VM6kLsy0x7UWzbYWQtwcSyXNNoUxv+jAXMcE608k2sz3XgVriGLXfGHJeVflB3r6bJZ9wza/rZ
	vNeP8YNX6UmpZOnb/9z85B0lpnuhI2OF72184OCY1ocAs4Ul3rDM2CZdGCQ==
X-Received: by 2002:a05:7300:7c04:b0:386:a728:6c11 with SMTP id 5a478bee46e88-389fc93a7c5mr4149189eec.17.1797174027605;
        Sun, 13 Dec 2026 07:00:27 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.172])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm22422721eec.4.2026.12.13.07.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:00:27 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>
Subject: [PATCH] ALSA: usb-audio: add missing memory barrier in snd_usb_lock_shutdown()
Date: Sun, 13 Dec 2026 23:00:22 +0800
Message-Id: <20261213150022.1700396-1-hanguidong02@gmail.com>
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

In snd_usb_lock_shutdown(), snd_refcount_get(&chip->usage_count) executes
a relaxed atomic_inc(&ref->count), which is unordered with respect to
accesses to other memory locations. On weakly ordered architectures such as
ARM64, RISC-V, LoongArch, and POWER, the subsequent
atomic_read(&chip->shutdown) checks can be reordered before the increment
of chip->usage_count becomes visible.

This allows the following store-buffering race with
__usb_audio_disconnect():

  CPU 0 (snd_usb_lock_shutdown)      CPU 1 (__usb_audio_disconnect)
  -----------------------------      ------------------------------
  atomic_inc(usage_count)            atomic_inc_return(shutdown)
  r0 = atomic_read(shutdown)         r2 = atomic_read(usage_count)
  r1 = atomic_read(shutdown)
  atomic_inc_return(active)

  Initially: usage_count = shutdown = 0
  Allowed under LKMM: r0 = r1 = r2 = 0

As a result, __usb_audio_disconnect() may disconnect the card and tear down
components while a concurrent caller of snd_usb_lock_shutdown() proceeds.
The subsequent atomic_inc_return(&chip->active) in snd_usb_autoresume()
does not prevent this race, because both atomic_read(&chip->shutdown)
checks occur before it and chip->shutdown is not rechecked afterward.

Add smp_mb__after_atomic() after snd_refcount_get(&chip->usage_count) to
order the increment before reading chip->shutdown, preventing this outcome
under LKMM (verified with herd7: Sometimes -> Never).

Fixes: 47ab15459382 ("ALSA: usb-audio: Avoid nested autoresume calls")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
Found by auditing atomic operations used for synchronization.
A similar fix can be found in 9b4df0baa2aa.

 sound/usb/card.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/usb/card.c b/sound/usb/card.c
index 59979b793fe9..a3e61db399f9 100644
--- a/sound/usb/card.c
+++ b/sound/usb/card.c
@@ -1148,6 +1148,12 @@ int snd_usb_lock_shutdown(struct snd_usb_audio *chip)
 	int err;
 
 	snd_refcount_get(&chip->usage_count);
+	/*
+	 * Order the usage_count increment before reading shutdown.
+	 * Pairs with atomic_inc_return(&chip->shutdown) in
+	 * __usb_audio_disconnect().
+	 */
+	smp_mb__after_atomic();
 	if (atomic_read(&chip->shutdown)) {
 		err = -EIO;
 		goto error;

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.34.1

