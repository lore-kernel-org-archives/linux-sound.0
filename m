Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682681;
	b=HlG42kDcYJqNSzU657XNbhj/D5oJPwIv1/uPawk5X45qJQob1n2rjOEhTTbXgcNYSaJZ
	 3+2OoC8/MYYAdeCbFDmrls4TnMF/mgNXtuKl29gYcA4g2WMXnJniqQanzwIfEV2ZM0jaK
	 LCFrwoIUtJcrf44pYZgBeG+4o8lh1mIQxmO0eMCZycoaFImM8g/f9AvebqRylrAaZxlE3
	 tp/Ekd3YwXRzGe5irym6S1et/L18XvB7CtrHzXFk2YUyb1e1x5D8dL/g4tTQCOu+KjmO6
	 rqhrSeFAi94Zp/VdHvHDJJ3ZtdYvffdhjVvl5jPxiPPMYm/gqicEZwtECo/+4DgIbfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682681;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LeMLxaJKvRh+46CpYwGN/KqBqZvnMExQ0lQzDZm2AH8=;
	b=upvz21rGzomm3rW0TJjlzm0TXsy7C34aOuMygw6k0Nk2IK+sf5qCqoHcVy2OBKCrbKg8
	 J+qrQ7xu/GuLfVJVXSgR8ymKwoMpzbW2Dg00cqsk26TxtWA6PLaTyBlaKcI/90p059csw
	 fVNHUMJ0u+qZCCsaxz+2tgjbBF7HP2kkqmcRaGHnB9NEzZwl85zqSX8PHbmGCHJVGY80p
	 AgAo6PaoslFEZHR6DaYRZ+TE3s40whoecPZm4YPUU+x5690eg1Y19wf6AtU/gLShCLWC7
	 fkKW7TU4Z1HDrxKNH1p7TSVhc2+DYKbB24nrwSG8YyZ/d2Hz+Q/aQFdjdr+JfCNMGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SzGLz9Fk;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80B4606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 02:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SzGLz9Fk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Le
	MLxaJKvRh+46CpYwGN/KqBqZvnMExQ0lQzDZm2AH8=; b=SzGLz9Fkvdt7U3fSB4
	N9ojS5wDISaaTOJTH+PSGAPee++THJNpOHO6VRh590px1/+ct04B1NTy3+hL33f1
	XV1tpq9bjw+mko8pJmgSdpAXpHOdk1sop2mpm+F/3HecxczwHhJEjZ8iiCmR+Rhg
	p0TKyjVRZI1219lXGOmR0B3BE=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3P2UduDVroFA0Rg--.24531S2;
	Thu, 31 Dec 2026 10:04:14 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tiwai@suse.de
Cc: perex@perex.cz,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: seq: check access on the pinned queue
Date: Thu, 31 Dec 2026 02:04:13 +0000
Message-Id: <20261231020413.1225763-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3P2UduDVroFA0Rg--.24531S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKF4kXw4Uur48GFy3ur1kuFg_yoW7XF4Dpr
	WqkryxWw1kGrs7WFWDta1DXF17WFy8GF47Wwn7t348Crnaqr4fuF1jyr129F4fGrn5Wwsx
	WF48KFs29rWfK3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UBKZAUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8h5da2s1uB45UwAA3I

SET_QUEUE_TIMER checks access on the queue named by an ID, then looks up
that ID again before changing its timer. If an unlocked queue is deleted
and a locked queue reuses its ID between those operations, a non-owner
that passed the first check can change the new queue's timer.

Pin the queue before checking access and perform both authorization and
timer updates on that same object.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: Baseline and patched x86-64 bzImage builds; deterministic QEMU queue-ID reuse test. The baseline writes resolution 1234567 to the new locked queue; the patched run leaves it at 0. Both tests exit 0.
Reproduction: https://gist.github.com/shaos26/c81f35520ee6052e041247f406a8913e

 sound/core/seq/seq_clientmgr.c |   12 ++++++------
 sound/core/seq/seq_queue.c     |   16 ++++++++--------
 sound/core/seq/seq_queue.h     |    2 ++
 3 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/sound/core/seq/seq_clientmgr.c b/sound/core/seq/seq_clientmgr.c
index 38b823338cc5..38d377da1aa1 100644
--- a/sound/core/seq/seq_clientmgr.c
+++ b/sound/core/seq/seq_clientmgr.c
@@ -1770,13 +1770,12 @@ static int snd_seq_ioctl_set_queue_timer(struct snd_seq_client *client,
 	if (timer->type != SNDRV_SEQ_TIMER_ALSA)
 		return -EINVAL;
 
-	if (snd_seq_queue_check_access(timer->queue, client->number)) {
-		struct snd_seq_timer *tmr;
-		struct snd_seq_queue *q __free(snd_seq_queue) =
-			queueptr(timer->queue);
+	struct snd_seq_queue *q __free(snd_seq_queue) = queueptr(timer->queue);
 
-		if (q == NULL)
-			return -ENXIO;
+	if (!q)
+		return -ENXIO;
+	if (snd_seq_queue_access_lock(q, client->number)) {
+		struct snd_seq_timer *tmr;
 		guard(mutex)(&q->timer_mutex);
 		tmr = q->timer;
 		snd_seq_queue_timer_close(q);
@@ -1786,6 +1785,7 @@ static int snd_seq_ioctl_set_queue_timer(struct snd_seq_client *client,
 			tmr->preferred_resolution = timer->u.alsa.resolution;
 		}
 		result = snd_seq_queue_timer_open(q);
+		snd_seq_queue_access_unlock(q);
 	} else {
 		return -EPERM;
 	}	
diff --git a/sound/core/seq/seq_queue.c b/sound/core/seq/seq_queue.c
index 0083ea46558c..c8f17017f047 100644
--- a/sound/core/seq/seq_queue.c
+++ b/sound/core/seq/seq_queue.c
@@ -342,7 +342,7 @@ static inline int check_access(struct snd_seq_queue *q, int client)
 /* check if the client has permission to modify queue parameters.
  * if it does, lock the queue
  */
-static int queue_access_lock(struct snd_seq_queue *q, int client)
+int snd_seq_queue_access_lock(struct snd_seq_queue *q, int client)
 {
 	int access_ok;
 	
@@ -354,7 +354,7 @@ static int queue_access_lock(struct snd_seq_queue *q, int client)
 }
 
 /* unlock the queue */
-static inline void queue_access_unlock(struct snd_seq_queue *q)
+void snd_seq_queue_access_unlock(struct snd_seq_queue *q)
 {
 	guard(spinlock_irqsave)(&q->owner_lock);
 	q->klocked = 0;
@@ -383,14 +383,14 @@ int snd_seq_queue_set_owner(int queueid, int client, int locked)
 	if (q == NULL)
 		return -EINVAL;
 
-	if (!queue_access_lock(q, client))
+	if (!snd_seq_queue_access_lock(q, client))
 		return -EPERM;
 
 	scoped_guard(spinlock_irqsave, &q->owner_lock) {
 		q->locked = locked ? 1 : 0;
 		q->owner = client;
 	}
-	queue_access_unlock(q);
+	snd_seq_queue_access_unlock(q);
 
 	return 0;
 }
@@ -440,7 +440,7 @@ int snd_seq_queue_timer_set_tempo(int queueid, int client,
 
 	if (q == NULL)
 		return -EINVAL;
-	if (!queue_access_lock(q, client))
+	if (!snd_seq_queue_access_lock(q, client))
 		return -EPERM;
 
 	result = snd_seq_timer_set_tempo_ppq(q->timer, info->tempo, info->ppq,
@@ -448,7 +448,7 @@ int snd_seq_queue_timer_set_tempo(int queueid, int client,
 	if (result >= 0 && info->skew_base > 0)
 		result = snd_seq_timer_set_skew(q->timer, info->skew_value,
 						info->skew_base);
-	queue_access_unlock(q);
+	snd_seq_queue_access_unlock(q);
 	return result;
 }
 
@@ -649,12 +649,12 @@ int snd_seq_control_queue(struct snd_seq_event *ev, int atomic, int hop)
 	if (q == NULL)
 		return -EINVAL;
 
-	if (!queue_access_lock(q, ev->source.client))
+	if (!snd_seq_queue_access_lock(q, ev->source.client))
 		return -EPERM;
 
 	snd_seq_queue_process_event(q, ev, atomic, hop);
 
-	queue_access_unlock(q);
+	snd_seq_queue_access_unlock(q);
 	return 0;
 }
 
diff --git a/sound/core/seq/seq_queue.h b/sound/core/seq/seq_queue.h
index 97ca660532be..ae76bba1e927 100644
--- a/sound/core/seq/seq_queue.h
+++ b/sound/core/seq/seq_queue.h
@@ -83,6 +83,8 @@ void snd_seq_check_queue(struct snd_seq_queue *q, int atomic, int hop);
 
 /* access to queue's parameters */
 int snd_seq_queue_check_access(int queueid, int client);
+int snd_seq_queue_access_lock(struct snd_seq_queue *queue, int client);
+void snd_seq_queue_access_unlock(struct snd_seq_queue *queue);
 int snd_seq_queue_timer_set_tempo(int queueid, int client, struct snd_seq_queue_tempo *info);
 int snd_seq_queue_set_owner(int queueid, int client, int locked);
 int snd_seq_queue_timer_open(struct snd_seq_queue *queue);

