Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983841;
	b=dj3t2AtvxTNJnyvSR6BsFFwRxVtoRKdUy2bgaZ8IMRPBHaXGKyEx2nEgDXU2YGuLM6lm
	 W3Jg0c+9yXZ42rDuVKqLxmmort9PMwGW0oAoH8h3oYkeIl8pMDN2ECR3ksOtqPBcT/mPu
	 sJwf+2z3wvA6xerE2gQOeoiBq/MIjGYMXD8BEU4FTNmQzdIzlm+F5Z35KeSLwnCwFf3Dm
	 /sdTnbde3nv9ubz8steZO6XwlEVsaNk5ICmhfrA/9xv2dgvjMYgzLFmL8BJjBI29ZJnbF
	 hwxyK4jV5gBquQTfW8qxr4OG/GHa8DkHaV89pZuHY+wqdYRwpLlBjxDS+DFUpIqk5/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t/vQ5/74TMEddHUqkq9GV4szmHLYhWOJbZcnUG2YxDY=;
	b=Md12GQN163upuFuynKO41UBbBNTJMLuGQRMeBF7QyqMLkkp2g6W2yaZbMRoeHhowe+3L
	 CPeWYJy9Xkn5omzVvD9UyhGpPM9cSaVHl2h02wi7HhObiNUfRl62jo1MXykGYUjLDIp3f
	 PnYxgdacvHvkWiEO+poNcEfDZGUc7BoIUEP7e0TOwdvxa3wbNpEM/9C9OUaNNeWV6s0TI
	 GXimzsS1qREN9zvrZjIuJVrD/p7iE4LOhIMJ2Loezu8SWbkE2QlZh0rjtHIabk1c6CskX
	 /s1jPn7sCVlwWh4atZqnh1SsCRjwYMhJb+RlV/jK1tbBDF3JWxqmALH/H/5+xhKrLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKJfqoQl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB3B606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 10:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKJfqoQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212651F0093B;
	Fri, 11 Dec 2026 10:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983841;
	bh=t/vQ5/74TMEddHUqkq9GV4szmHLYhWOJbZcnUG2YxDY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LKJfqoQlMdacPjP6PyhVKyDXYQgcQjKzVw3+uAbGy/auGtcUZvuFpyzrmthSiPaEx
	 vjcopCBMVvKMGWMMw4cK14JicZ6vtbQnz4bFtzPDAt+Ox4VjazWptXFTnY6LtRgney
	 8iMijfkz0n0mv54F2A8RBwk9w7qJ31yhvWKHweHup+F3LFJZQ2Zc4mQzqo2DdDzGw+
	 uaAEvTEaGmPTKskZ49J0lVclnG2eEfO4mGRHvVqUpYZORW/BXTxvyFjH4GZo6Gt5c0
	 cXrla/ylHQ4KW/gaQKXBZkoD61wKqDCde0dxP1agWsmkwoTKnx5gHu3xml+rBn+cGP
	 bpiUSssENRePg==
Message-ID: <sashiko-outbox-263050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ALSA: seq: Don't assign to the queue during
 deletion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261211092352.1381196-1-tiwai@suse.de>
References: <20261211092352.1381196-1-tiwai@suse.de>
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
Date: Fri, 11 Dec 2026 10:10:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] ALSA: seq: QPTR_DELETING sentinel dereference in
  queue_list_remove()
--

commit cdc58ff28422909440889ba7af5785e60627da7f
Author: Takashi Iwai <tiwai@suse.de>

ALSA: seq: Don't assign to the queue during deletion

This commit marks queue_list[] entries with a QPTR_DELETING sentinel during
deletion and clears them only after queue_delete() finishes, so a new queue
cannot reuse the same ID while the old one is still being torn down.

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
&q->owner_lock.  Because queue_list[id] holds QPTR_DELETING until
queue_list_clear() runs at the end of queue_delete(), another client closing
/dev/snd/seq can scan the same slot concurrently in
snd_seq_queue_client_leave():

CPU0                                CPU1
snd_seq_queue_delete(id)
  queue_list_remove(id)
    queue_list[id] =3D QPTR_DELETING
  queue_delete(q)
    mutex_lock(&q->timer_mutex)
    ...
                                    snd_seq_queue_client_leave()
                                      queue_list_remove(id)
                                        q =3D queue_list[id]
                                        guard(spinlock)(&q->owner_lock)
                                          <-- invalid pointer dereference

Dereferencing ((struct snd_seq_queue *)-1)->owner_lock crashes the kernel
while holding queue_list_lock with interrupts disabled, and if panic_on_oops
is 0, leaves queue_list_lock permanently held.  Should queue_list_remove()
also check q !=3D QPTR_DELETING?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092352.1381=
196-1-tiwai@suse.de?part=3D1
