Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984800;
	b=sLJ8ClcdrwwvTVUcsUnM5/xepjM25Kigjf46XWmQCnhwZ1ZcXmKsSZQxzAmCNhooqaOf
	 XmoRaPOAjyCF68j+wimS0T5qbd7ycuiQFv7wgZttddw473/KmdompYkln6nmbZHvM71hC
	 VX2G6AKxd+2MQy3iiXZvs4hTZmOlu0Wg6ti9EhUVlU7DMvwx7zEBZHSNjJSVwMEv+xSMd
	 Xhq5TQKiA8JVRp7WNd8N6h+yjdXWDLUijH4QXRzqJnMp3lNV+968Zxi7ur/FvBYPrYVlU
	 TAoub84vIG8vjMmdSXdz6xcbXzGTO1QGztqasp+GZeZW5mAgoN4vsCjtawp0oHA0jbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K3T8y2BWmlIjNUUWTOENcF1OMlX94BpsrtKC1fMxHdg=;
	b=WJKu6KexPcnwVHbNSvafXJoPJGC2ECbg2aqvkszpy9vZsz4Jve7EjYATftrXTGn8my1V
	 r25qZMEySIMHTunszNM1XEPB5nV9BjuxGdAMTZcw/qgD03Ea2DEus14by0nzhqFVNPspr
	 YBKWZoPS6aTGLH1knhte190ENXyPuZTPzR6xZb+bOZcW+mtt/LospQjOhcCHdLo+PY/RT
	 prsdrITUo9Ez8tHeFFLQw11UXiGqO+LDfKWzD5iv69bgUhtlHzHX443C5Qoutzy0YpjFH
	 MHRxjl+e6q9D4mK57OFVJhnwuDXGvj5WE9VX589zs8tHmKLrXCWQDmlNqvtRIG7aTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYWhBNPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DCB606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 10:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYWhBNPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768781F0092B;
	Fri, 11 Dec 2026 10:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984799;
	bh=K3T8y2BWmlIjNUUWTOENcF1OMlX94BpsrtKC1fMxHdg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lYWhBNPOs0TghFY95BjTPeGNFDCm2zLpjOvluk+rPiJBE0UKKnHYchyhTsiD6WNO1
	 DsT/Pw6OkxjqKqSSd8UUaW1ja4L+xwvm9+lmYOADlfLc0ugQmXHOTMHY+JpnGIxiw7
	 btu+bqhQ/tPNvQuyhyTkQI1sh24ERVyJQbGsNBuyMdDQyZTEDtAmD2q6XSC4QZ6Vje
	 olLZ+AEesjysQYifIJQlxrMvqdeN3XPStejWaAItXwNtBv2iEG25HTyEY+G/6gxNtt
	 odzm1eP2Gh0dV+AQnTZ7Qvm/Tr3okMSAo09lswTM8Fj7BjNhP470+UG0pCT4LlaqdI
	 yfUjcqzYpRAaA==
Message-ID: <sashiko-outbox-263085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ALSA: seq: Call snd_seq_timer_open() and close()
 directly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261211092352.1381196-2-tiwai@suse.de>
References: <20261211092352.1381196-1-tiwai@suse.de>
 <20261211092352.1381196-2-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:26:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] ALSA: seq: invalid QPTR_DELETING dereference in
  queue_list_remove()
--

commit cdc58ff28422909440889ba7af5785e60627da7f
Author: Takashi Iwai <tiwai@suse.de>

ALSA: seq: Don't assign to the queue during deletion

This commit marks deleting queue_list[] slots with a QPTR_DELETING
sentinel instead of NULL until queue_delete() finishes freeing the
queue, preventing a newly created queue from reusing the same queue id
before cleanup completes.

> diff --git a/sound/core/seq/seq_queue.c b/sound/core/seq/seq_queue.c
> index 0083ea46558cf..6d2761a67989e 100644
> --- a/sound/core/seq/seq_queue.c
> +++ b/sound/core/seq/seq_queue.c
> @@ -46,6 +46,8 @@ int snd_seq_queue_get_cur_queues(void)
> =20
>  /*----------------------------------------------------------------*/
> =20
> +#define QPTR_DELETING	((void *)-1)
> +
>  /* assign queue id and insert to list */
>  static int queue_list_add(struct snd_seq_queue *q)
>  {
> @@ -74,7 +76,7 @@ static struct snd_seq_queue *queue_list_remove(int id, =
int client)
>  		if (q->owner =3D=3D client) {
>  			/* found */
>  			q->klocked =3D 1;
> -			queue_list[id] =3D NULL;
> +			queue_list[id] =3D QPTR_DELETING;
>  			num_queues--;
>  			return q;
>  		}

[Severity: Critical]
Can queue_list_remove() dereference QPTR_DELETING?

Unlike queueptr(), queue_list_remove() only checks if (q) before taking
&q->owner_lock.  After queue_list_remove() stores QPTR_DELETING and
releases queue_list_lock, queue_delete() sleeps on q->timer_mutex,
snd_seq_timer_close(), and snd_use_lock_sync() before calling
queue_list_clear().

CPU0                              CPU1
snd_seq_queue_delete()
  queue_list_remove()
    queue_list[id] =3D QPTR_DELETING
  queue_delete()
    mutex_lock(&q->timer_mutex)
    ...
                                  snd_seq_queue_client_leave()
                                    queue_list_remove(id, ...)
                                      q =3D queue_list[id]
                                      guard(spinlock)(&q->owner_lock)
                                        <-- invalid pointer dereference
  queue_list_clear(q)

During that window, any other client closing /dev/snd/seq scans all
queue slots via snd_seq_queue_client_leave() -> queue_list_remove(),
loads (void *)-1, and crashes the kernel while holding queue_list_lock
with interrupts disabled.

Checking if (q && q !=3D QPTR_DELETING) in queue_list_remove() would
prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092352.1381=
196-1-tiwai@suse.de?part=3D2
