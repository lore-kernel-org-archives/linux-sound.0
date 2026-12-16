Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395525;
	b=gd1xOPChJt+aThYMhM7MdOiBAluCBGuG+fMA8ZSFa+2d1r9DrS0po8fZZqeHHAGTFReW
	 J2JATVj2EY++gI3Bx21+4YrAb66g6TF+aTUr7X6v80jJrYhbyUIo3Ui+h6K0LBcpi+Uzg
	 xW6AcNcPb+8zecJz7bBSpmfCLOstMpn2l2o3U4Tnj7XqVAdhrHywxATnJmd9qA4lK1UBw
	 kI+gcf64DW3SJP7VkvXaQ2mDixwdLVw5ndxIVSieOQOp7nZvqQf6MeIPjEQM9M3By8JC7
	 DrUc42Xvn7ewYcNZihjyH3Ny1Bu7rkFSME15oJiUaD2Mj5oQc35sBGZR7UXfRWvXpOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xj7j5UMrC04EVchunJt45XFe9S7265gaGiGeEnqL5Qg=;
	b=BK+jdJnt0FlZmgvSmNwaX0pUAzUWdU34W1XfNkq0K+Aybm9fcK4cW7sAW8ckwFEJ9v2p
	 y2e/RLD14WTYWN05gbRVzYJ/JOV1NPrxbFTyeFgD9MHmJqmo443jcPg5QYYg9TBGLboZr
	 YSN4VEQbnP8QPLR81joDO8ys842ks42z+vZ9MSx8Om1GmahRiij3/vXbfbLyzNAgXIh6N
	 UTaI4wcs4u0aPORGSpfkLRKpVDsZih4Gz3Ojz9jTGV1P3slEoIIvS1jyxEtG3hrvxnJNx
	 W0splOMcRBuDLwaAmcsZXpvk2PKKGI5lpF4iYvfoAPxZo5yD+X0TcRbmmncuT73qm1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=So+EzWJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F4A606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=So+EzWJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9456C1F01562;
	Wed, 16 Dec 2026 04:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395524;
	bh=Xj7j5UMrC04EVchunJt45XFe9S7265gaGiGeEnqL5Qg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=So+EzWJpi5alVmVpvet9pBgdO1XsAyl67RIFVkLGqxFO/LsjSbfkz5xkAjI5gto7Z
	 WjcqkoMi3d1fxI7M/cO+Z1FjzHvX1ST+SOdxaYntpEVU/SR3yXIbjcXJDI/zHviRcz
	 39ZdOagEi+gdE2pP0VlyQE93+0JeiHeMHtuWvZcqFlASRpw8jDIQAmWQ5FnNVIn49a
	 SdzSPV98AjN+pCM8JfYzk5y4J12scBkRMAELGH63BwfhH7JJhm5u73waNEWl1dwSV1
	 AEhSgcW6obP+yLh5lI4MMm2Kogt81r2eybD7EMxXL57I2ZBtFBdrdakIKP28dscoFL
	 rGjYE3huD0ojg==
Message-ID: <sashiko-outbox-272073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/26] ASoC: soc-card: add snd_soc_card_connect_rtd()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87pkv1zwiu.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87pkv1zwiu.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:32:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: misleading return-value comment in
  snd_soc_card_connect_rtd()
--

commit dbcf4e07483b63480d8b917d19f9291d035478dc
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

ASoC: soc-card: add snd_soc_card_connect_rtd()

This commit adds snd_soc_card_connect_rtd() to append a PCM runtime to a
card's rtd list and return its rtd ID, and converts soc_new_pcm_runtime()
to use it.

> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index c42fe8cc5af95..5f4ffbff1c7be 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -60,6 +60,13 @@ struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct=
 snd_soc_card *card,
>  }
>  EXPORT_SYMBOL_GPL(snd_soc_card_to_rtd);
>
> +int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_p=
cm_runtime *rtd)
> +{
> +	list_add_tail(&rtd->rtd_list, &card->rtd_list_head);
> +
> +	return card->num_rtd++; /* return total number of rtd */
> +}

[Severity: Low]
Is this comment accurate about the return value?

Because card->num_rtd++ uses post-increment, it returns the 0-based
monotonic ID assigned to rtd->id in soc_new_pcm_runtime() rather than
the total number of rtds, and soc_free_pcm_runtime() never decrements
card->num_rtd.

Updating the comment to state that it returns the 0-based rtd ID would
keep future callers or edits from treating the return value as a count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D4
