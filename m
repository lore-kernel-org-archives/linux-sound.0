Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370787;
	b=zDRaIAAiEph6+SORnq+qG+Ks351DqtgIvz5nfN67YcN50MU9N5X9Nlrf0WmIfG15faIk
	 2jHqfzzgxQGsh14O3r3S/LZ2aezs9SSdPZ1hhzzM5eRCbkvzDuxcL8O3irf0yeeImdC45
	 yUBepjmDx8V1a4NRB7MpmYfTy0KPAj8ZmlFDj1BvuuNybBOmPXy2tOCLAGeBPmpfG0/YQ
	 96+zTAuhB+atuIJDWiutX8Prdd63+3lwAXT6hQNF5mLdz4jSUCU/xOBE0vgOXOflybRiN
	 +hwNlmR1NWFNr9lXqTjvcMUm0Z3Lt9ZKHKMYM7mnv81fpTmU4lyHQMVhedJqDtzq8oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tDxDxLiukhra79cr/3hn0/12Z/JiczSwVpzN8INTC1I=;
	b=KvpzK3EzpTrxxKAnBYRhcBdkkDkrabj2rYfFXTdBrVjnSm+Zql1v7WnHg+ENKS5Mv8jX
	 CZqbp4zyaTP9PktDf5/rdIxTRcTHVWtxrD8oL7Lg+yVD/LHU+OPRT8KQ2PCeYDdQYsKhV
	 rfwPWYxD/xvyUQ8xtA2SyTYPCVxnVeEVSqgLRN2cDpwFWNJhhgNme2VX8AEv5LsknP5ze
	 Vxg5CDbAZ9KryvCqHXCYWCBcG4pOa08OICImKx1FuopYl+hZ70Vjgs86u7azXoLuSEW57
	 +xn47sCE/w94n6gTXdZsKUVoDNH8VW1Ajdtl6iVSzGBtNTzBSyxLvTPn4cohNJT0fdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7jn9Qob;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CF0606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 21:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7jn9Qob
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b40a522c00so174991a91.3
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 13:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797370787; x=1797975587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDxDxLiukhra79cr/3hn0/12Z/JiczSwVpzN8INTC1I=;
        b=L7jn9QobQODS210kwIVvq/mnbsO07fiwpgQ1jBFQa8/vYMO+NNeZi+vkQbyqXDeN5O
         m7A9Inu+xxySNS+YqbKiSojrWIuvdoOZsyukn5oq4IOzX3rFifGEiB4nDyEMK3MH+Xyi
         60oTmWC2yvHdIXpunMjNoWw2gXukj3WXVuZ0mPp/YA0D9I7VSCyBXfKtUJ+/0ZVi6bpt
         QbeJo13uAtALsuObC3LTj1cFO30giZzvQPiv9Es3o3P6XH32DEcbE5APzMZfb3Bmi8Zh
         nOkQzUQVTUrqndtDfqwZP5ft1vWnrtvnIFOzfgtJGlcFrmYM9bh2dXu6SXGd2Qzw+mBx
         kS6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370787; x=1797975587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tDxDxLiukhra79cr/3hn0/12Z/JiczSwVpzN8INTC1I=;
        b=sIbutYOAnUa4B/JrYK1nuPh9htYyYlNoMLdCD0t9V5exoitYD/vFDB9CrpKfyTqdAz
         X4/rfp9r2YzN4FotgvBFF7YPZ05wasc8h8Av7QpB98iOGcBXUmqJUBannhuhXRtA8soU
         XCliBMld1YxXeDzfo4Yx5bOzOl6FjvI/1gNldQ17CW9v8JkQ1beMpRM5Ncr9VRghs5VX
         owMrVenOXdZYJe+LIM6j7ls15xGi1wRd40lSbYMAidx7iqbmtd0nerb5D9hD+IDrdBgU
         3AOiFYflw6kTJ8RYNTb202LYyfd9czjoGNbJLNwv6BTmghgxwh7jgvj2SDSwvUmnUgMd
         n+cw==
X-Gm-Message-State: AB4q+uFnVgM5fU/oNhFTBDTp3rqH5HkIrh3hPP9XZV/b4ASpT2XkEDbD
	IF1Dc4ZsK7NOIZ6dviesz3hGRZkQuOjWH+vTQihnyTAgQz8i222g5uuYcowxrORtFkY=
X-Gm-Gg: AZFdTZfUrgx9NFYEDkWmMyYW/osRMuImLesAConG77oitHbRRtLg+lQRsA2E+HMHLSh
	E4Dj9Ru/qNzr7nd+UDz01Kw+JEMWyMdsotyuarLw5j717UnxzgX78bvS16UX+OLrDiVLuVhFlQr
	RIlFW7ADhBEofPlR8h4TWKEw73a8N4r1N7VL+eC8pXCYRSLHsZ4DRUY0WW7TYTNkH+lVPbjv2J1
	ZCB4e3NluXNgnjWp5rbociVWaPXjD1CWx2uXwFe/eQAqh0BI0cF0YBDPdfL4ltWU4vc+/goKDax
	zmofVdFu6bVwruZlA2tgicvdyg2AZY++HL0gYJ5fMi/FSr5qfMdYEfLtp9fdCahs0zqwtOvTs7W
	/Zf4hJCNz1bdWy8mefgWRtSLbrcOp5Fd/FxdLDBXO5EZ8WoYSYeEMSJq1OEYo5r5AEW5l/u7V8A
	mtCkaRfNtNofK/KTd8rSDJLfUgd8dDq+FqHy1NE2KYTR/JBLJvFouiR913ep1ypVqkzm0dM99Fc
	3nUWd2QD2m7j36+7qQpd4Lm9ZUFz6fmCZHmf/DW0AFKNi7P6k3S2OCNGvozLKwFzF3xRYBqnpLl
	imJlMY8TgbA0ZkxPknHLptfF6RJJ4TvzcIwT5ZPCTgjw2SkU85gtoN5DLYTR4M13yF0qL0oPpt2
	Jz8ytRZenbJJiCxV4TOGj39Smv66BTFo6gLA=
X-Received: by 2002:a17:90b:5890:b0:3b4:e3e:642 with SMTP id 98e67ed59e1d1-3b945d1f7c6mr1247283a91.0.1797370786559;
        Tue, 15 Dec 2026 13:39:46 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aee70ebsm232371a91.3.2026.12.15.13.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:39:45 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Norbert Szetei <norbert@doyensec.com>
Subject: [PATCH v2] ALSA: seq: Close a re-opened queue timer before freeing the queues
Date: Wed, 16 Dec 2026 06:39:30 +0900
Message-ID: <20261215213931.65818-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261215013716.46882-1-z2ad0nam@gmail.com>
References: <20261215013716.46882-1-z2ad0nam@gmail.com>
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

Call snd_seq_timer_delete() before freeing the priority queues. The
queue is unlinked and all borrowers are gone after snd_use_lock_sync(),
so the timer cannot be re-opened any more, and snd_timer_close() waits
for a callback that is still running.

This was found with the help of an AI coding assistant. I reproduced
the use-after-free with KASAN on x86_64 in QEMU, with a reproducer
that I can share privately. With this patch applied, the reproducer
runs without any report.

Fixes: 2c4dc0ed50b0 ("ALSA: seq: close a re-opened queue timer in the destructor")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
v2: move snd_seq_timer_delete() before freeing the priority queues
    instead of a second close, based on sound.git for-next (Takashi)

 sound/core/seq/seq_queue.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/core/seq/seq_queue.c b/sound/core/seq/seq_queue.c
index 5c3d6ce6069..1691fc3d66f 100644
--- a/sound/core/seq/seq_queue.c
+++ b/sound/core/seq/seq_queue.c
@@ -147,9 +147,9 @@ static void queue_delete(struct snd_seq_queue *q)
 	/* wait until access free */
 	snd_use_lock_sync(&q->use_lock);
 	/* release resources... */
+	snd_seq_timer_delete(&q->timer);
 	snd_seq_prioq_delete(&q->tickq);
 	snd_seq_prioq_delete(&q->timeq);
-	snd_seq_timer_delete(&q->timer);
 	queue_list_clear(q);
 
 	kfree(q);
-- 
2.47.3

