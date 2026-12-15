Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351114;
	b=1xvcZEml1qroUAszbay6PPP+fqnAmyQ+J8Z4kPWqC0GOALeJcCTqwXFrn863gS3AL604
	 iFAMuH5bGCd8oGwsSCIWc4+tMxWUYMu5qaWR1mX2ScBtOqGH6hpu2XEZ5AIrLPNdwGsVI
	 oainqKSKPRtkBc3Sy+ZPvjXzc/KKUFh6dmRmV6O/bwgu0t6vACcesf9PeBvGT3xMBwVb5
	 81BhWewNwnjXT5cw6xk9gPytHMdXAoUASNVFxrRsSkYTrQXhQR3vyu8FQFzDtrME9x9IN
	 CLVBYYNWNHF4QHe+Qz3rnyw7OoOue6sme1HfJ6Uo5HdlVC4Z0fhBvX4RkXftgXRCx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e/8hyn7lBTwL7K5jKciIUk0H4Q3nNPRevCmY6bqRUXo=;
	b=QFLOVL+bz+E7oBF1VtG2XnkfZNicYIpBn6CpZjW/28G52WhOpUjegxGQaE/h4gmaTosj
	 7yAa8cvWv41U9U47YRiI/vKpVc+exAutsvoATPxg/72NYDQbFNjsJr7pvQNuqKYV1hE43
	 2NrmyQ+1GDhbEVL4P86qKZr9vuIp/mtf7p9DQ1IiQj9Ukd2QfZLL5dUqwKfnzLlohfaLn
	 iujSs58oYd7OHyWkJ39GP5MDyNT0kMnUS9x9rocs0k7Ev6/H7lOHaT0YJNQdONxBOUhHX
	 UCMxCKAj4fu/vaif6dKqCYAOGKyZxeY+YT3ZM163CeVcpn3jVsVdmRUGI1qblPBqddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iwu6gNzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD08606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 16:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iwu6gNzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0953E1F00936;
	Tue, 15 Dec 2026 16:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351114;
	bh=e/8hyn7lBTwL7K5jKciIUk0H4Q3nNPRevCmY6bqRUXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Iwu6gNzPLs3TkkAWXHUja76y3CGN9BZacCV1a5J40aY2Ls/Gpj5sROLh8nnVsQXls
	 CoYEFhwDzt0B/9q2bYNUsyxIQqGJv0OBZ6/R+345H4vAXeJlhqKj1DbI7s9alVXonh
	 xKWVXc4aeS1BZToaqDvuKT0A4ZV1gZAZInmrI6R33Gn7asm2UESXRRXllOaoKbDyRV
	 lsXkHxWSRBiO9akVDHIa/qJrPCGWkjaYapxA3Gqf5G108DjoUxLRDpMR7+Bb3uIMvP
	 e4XU+vLbWt8lfYD1e9srJX1+cMQkKcxm1lCXK4LAminQObzG2yuM5DpcnuiPfPhkj3
	 0/gkr1Nxtt2qQ==
Message-ID: <sashiko-outbox-271055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: mediatek: btcvsd: bound bt_sram_addr index in
 mtk_btcvsd_write_to_bt()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Juntao Hu" <hujt25@mail2.sysu.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215160000.95930-1-hujt25@mail2.sysu.edu.cn>
References: <20261215160000.95930-1-hujt25@mail2.sysu.edu.cn>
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
Date: Tue, 15 Dec 2026 16:11:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: mtk-btcvsd: unsilenced TX SRAM slot on mute when table
  full
--

commit 9f45d08fd774a9912087cc52175d4c18fc7d5498
Author: Juntao Hu <hujt25@mail2.sysu.edu.cn>

ASoC: mediatek: btcvsd: bound bt_sram_addr index in mtk_btcvsd_write_to_bt()

This commit checks the bt_sram_addr[] table capacity before recording a
new TX SRAM address in mtk_btcvsd_write_to_bt() and logs a rate-limited
warning when the table is full.

> diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/=
common/mtk-btcvsd.c
> index 19329dd7c0d75..fa7e95bf90e5c 100644
> --- a/sound/soc/mediatek/common/mtk-btcvsd.c
> +++ b/sound/soc/mediatek/common/mtk-btcvsd.c
> @@ -457,15 +457,24 @@ static int mtk_btcvsd_write_to_bt(struct mtk_btcvsd=
_snd *bt,
>  	}
>  	if (new_ap_addr_tx) {
>  		unsigned int next_idx;
> +		bool recorded =3D false;
> =20
>  		scoped_guard(spinlock_irqsave, &bt->tx_lock) {
> -			bt->tx->buffer_info.num_valid_addr++;
> -			next_idx =3D bt->tx->buffer_info.num_valid_addr - 1;
> -			bt->tx->buffer_info.bt_sram_addr[next_idx] =3D ap_addr_tx;
> +			next_idx =3D bt->tx->buffer_info.num_valid_addr;
> +			if (next_idx < ARRAY_SIZE(bt->tx->buffer_info.bt_sram_addr)) {
> +				bt->tx->buffer_info.bt_sram_addr[next_idx] =3D ap_addr_tx;
> +				bt->tx->buffer_info.num_valid_addr =3D next_idx + 1;
> +				recorded =3D true;
> +			}
>  		}
> -		dev_info(bt->dev, "%s(), new ap_addr_tx =3D 0x%lx, num_valid_addr %d\n=
",
> -			 __func__, ap_addr_tx,
> -			 bt->tx->buffer_info.num_valid_addr);
> +		if (recorded)
> +			dev_info(bt->dev, "%s(), new ap_addr_tx =3D 0x%lx, num_valid_addr %u\=
n",
> +				 __func__, ap_addr_tx,
> +				 bt->tx->buffer_info.num_valid_addr);
> +		else
> +			dev_warn_ratelimited(bt->dev,
> +					     "%s(), bt_sram_addr table full\n",
> +					     __func__);
>  	}
> =20
>  	if (bt->tx->mute)

[Severity: Low]
Can skipping an unrecorded ap_addr_tx leave that TX SRAM slot unsilenced
when bt->tx->mute is set?

When muted, mtk_btcvsd_write_to_bt() skips writing to dst and relies on
btcvsd_tx_clean_buffer() to fill active slots with silence.  Because
btcvsd_tx_clean_buffer() only walks recorded bt_sram_addr[] entries, an
unrecorded ap_addr_tx is never cleared, transmitting stale audio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215160000.9593=
0-1-hujt25@mail2.sysu.edu.cn?part=3D1
