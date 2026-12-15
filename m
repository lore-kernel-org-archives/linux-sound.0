Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298652;
	b=zYC51dLBI1RD2FkGAMGMv1pKHOHGXwL6Y57+QDAAyPyCcYPWCzfauJywsnVEzyer7WYi
	 BJXDgPZ601Dgxd3jpWESvoMUaJ8Q6X2hHQKEHtJXTCxS5/ID/3QTAmFAshxN6v+oP499y
	 v3QHTiq5OmKn0L/DrHJHvfM8lNz+lVyMSRJXxRtD3M5j8M2FsanZRUWcjvv0cYKdEWs0q
	 U7/rtbquycUgvooEkQ1rdlb8fXgc8x4eiVQrW7wYnZf/P7N0KT9koB86UD8oYBzflfjA5
	 GMam3vRkM5n8LFLGPy0+AwDNN4T4IOyaofDfOxH//Rw4pPkpw7rTuw0pbVT0XlQ39Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p67MBcyRkn3jWMaQBVhxsI39TelWOpXpEhVRUMGfuxQ=;
	b=srXMi3JVri789k85EqmbcWrRXlxP5zSCclia/KcJJQOTa4PXV6DXF8g76OKQrRXL+tYP
	 HmgI4b7ge1K+jTiE7bDA+ZAsVDJhxA5jBNuzcUGgHg6HQgbw35Pu1M4yQFtWCcVPZeVni
	 SKYHmqGL8NT1SCf6LSkNEFJPT2+SwlZFFAcf7PE4Cenvv9Z9RtYzVsAqRcBb+owc1vEzW
	 xhsVJiu+HH9gQMXNZMgRJUJIMVbMcKrUhGzKwaJyCi+o+gO6L9Vj3ZXTHM0B2p6tmvfIJ
	 L/005Baz4NVB4XZeRbJFLf+KANBd9rKM4GyvQ4xy/Ybt1qVzXaU6nHvbeamKSSjtbsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpMu2FPb;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B174606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 01:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B174606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpMu2FPb
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdec7d572bdso9711a12.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298651; x=1797903451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p67MBcyRkn3jWMaQBVhxsI39TelWOpXpEhVRUMGfuxQ=;
        b=DpMu2FPbiiSne6L5PNh0H+fuAbVuUOeI+APS2P/fZ3Pczn9UX2eTVg/8WFds2pi9Lk
         WUUGOrGsou38rn9N8wwpnhr8lmLrOqcssQsZDLpOiCyI+MjIRX6GCeYLv7hWx/adyJN2
         HkVGSXClqUagFqVUhRbB0J7QfF0r3+1r0+KuBFk1zG9Bf8Dg77M5qgfbrOk6M5T82cDJ
         ND9g1SczzF2iwEthxewaqAwN7pihAXqBXZBQ0WLWdHSnbtvitBR3ht2g5lzyIMmAtgAo
         tmoC9hJOWbJ8mQDOEMDxEEWOxU+95sU5ZtmpHVRuy3tlrijHUCVUt1ZRutTWA43R0EDR
         z9UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298651; x=1797903451;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p67MBcyRkn3jWMaQBVhxsI39TelWOpXpEhVRUMGfuxQ=;
        b=MpIuTkptz6Mg2xX6BEsJ/Vp+Af9wnW4bdMjKeQ8firnDpIybUewUovb513XdMD524y
         mnSY64qlVz7BUibmEHQ3M5zI4D/ULODbJw4NExpzcuwB6supTkia+dCE5Uqnl/sK0GZm
         cWDgm9CCTrmWokg/yR29qmw6bA4iWJK0uqw7yLwP+uzY+5oiTQDB3zUKgf8pPot/erdZ
         0fPMywidaqkBG7C48jTxW6GHq3u2O1DroEMfpq8OIM8xd4A7Dy+tdYXkJPm8idek4oFp
         GlJSj3v2lL5ZjkjcmQXTZY1P4qegyFm2fBKZG6yzYwmabxzpJtRWrbFasaQrSyDP233T
         8Mmg==
X-Gm-Message-State: AB4q+uHJscdwYu3IUg8m/E/GIZ5jatfKoAZtKAf4MwFFWLhn3HHf1alb
	Z9kZgOehagbEeuteRDbxuuT41S5osv4OL62ttPKyqmG/lOObNS6hQobz
X-Gm-Gg: AZFdTZdoBQYIGL2svSjZ6AgwNxjwtNIjQ3Bf4R8oNOkwInJuPkBasVvrqo/uCh7jP8t
	0/OdV+popSStRIwplFOpF1V/WHLRNgpnQ6/6/b2BqfxNDPPV3H2Ndybiv77P/5ubHJ/dVT1vcPp
	pyzcAsM45HgYhe6BqUj7OXcZUHLz6mvxDvTbDwZ1U3g2TwGpOwZXRj0HLvrmPOQ02TQpbiTMfo4
	bCgnMtQva6OFXzCUCy86v7KPlJPYZyq56y6r8PKFAKJkH2RPeQXzyZKNsQuQ/BDSlg2ur4t4KWB
	dXA+pwzTtviAb3Gov76DvYg+iQFntu1PuD8lmCeZKHBRAMUk7MI2o8AXzo0Zu7qZnUWCMN6ttQc
	r7MTKHXBLeoDWJ39pryVWiI4gAK0yEYOzpKTDsoWifQ7ADBQKg2ZcN3YtxBkYCcdlv5aS01VMA/
	467BVEumaqh4j6DOrp9muUYxzdMS2sccVrTGTOa5NDqfrv8pH8iPLYP8iXQlHOU4eTxxa+4RJPK
	9wrq5zVjixv/aQAwd/cND9w6HdeW90Z9Z86omZdB5tFBjgDc7Dk9VPV1mJw5oD2mloCmNJBPYof
	jLIYONZm5CPaG7kIcsKSZfkT/0LQfkWEx1LHN2IZNAqPYO2Lj5xNccnZhc40itF/VWE81e6hLzn
	cNCrONIYttLmnVtz32fh8oedBI49tAuEtJqA=
X-Received: by 2002:a05:6a00:c1cc:10b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8e892ce6c7amr9989468b3a.3.1797298650607;
        Mon, 14 Dec 2026 17:37:30 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f9csm147519b3a.31.2026.12.14.17.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:37:30 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Norbert Szetei <norbert@doyensec.com>
Subject: [PATCH] ALSA: seq: Close a re-opened queue timer before freeing the queues
Date: Tue, 15 Dec 2026 10:37:16 +0900
Message-ID: <20261215013716.46882-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

queue_delete() closes the queue timer, waits for the borrowers of the
queue with snd_use_lock_sync(), frees the two priority queues and only
then calls snd_seq_timer_delete().

A borrower that took its queueptr() reference before the queue was
unlinked can re-open the timer after the first close
(SET_QUEUE_CLIENT), and another borrower can start it: a START event
that is still in snd_seq_queue_process_event() when the queue is
unlinked reaches snd_seq_timer_start() after the re-open.

Commit 2c4dc0ed50b0 ("ALSA: seq: close a re-opened queue timer in the
destructor") made snd_seq_timer_delete() close such an instance, but
by then the priority queues are already freed. Until that close the
timer keeps ticking, and its callback runs snd_seq_check_queue(),
which reads q->tickq and q->timeq and takes their locks. A callback
that fetched one of these pointers just before snd_seq_prioq_delete()
cleared it works on a freed struct snd_seq_prioq.

Close the timer again right after snd_use_lock_sync(). The queue is
unlinked and all borrowers are gone at that point, so the timer cannot
be re-opened any more, and snd_timer_close() waits for a callback that
is still running. The close in snd_seq_timer_delete() then finds
nothing to do.

This was found with the help of an AI coding assistant. I reproduced
the use-after-free with KASAN on x86_64 in QEMU, with a reproducer
that I can share privately. With this patch applied, the reproducer
runs without any report.

Fixes: 2c4dc0ed50b0 ("ALSA: seq: close a re-opened queue timer in the destructor")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Moving snd_seq_timer_delete() above the snd_seq_prioq_delete() calls
would work as well, but it conflicts with the queue_list_clear() line
in for-next, so I added a second close instead.

 sound/core/seq/seq_queue.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/seq/seq_queue.c b/sound/core/seq/seq_queue.c
index 0083ea46558..93a287d9b77 100644
--- a/sound/core/seq/seq_queue.c
+++ b/sound/core/seq/seq_queue.c
@@ -127,6 +127,8 @@ static void queue_delete(struct snd_seq_queue *q)
 	mutex_unlock(&q->timer_mutex);
 	/* wait until access free */
 	snd_use_lock_sync(&q->use_lock);
+	/* a borrower may have re-opened the timer after the close above */
+	snd_seq_timer_close(q);
 	/* release resources... */
 	snd_seq_prioq_delete(&q->tickq);
 	snd_seq_prioq_delete(&q->timeq);
-- 
2.47.3

