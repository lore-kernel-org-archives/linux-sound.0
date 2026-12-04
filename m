Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409008;
	b=HA56BGbLfYXWYhrftmY5DulLIDTY0CyrGMD7/NmcXb7oq14zkTUlhuvhsr1pvXXmgGJc
	 SUtansndIPGvBwBL0hOc+YgIjQSwGxMMwD4ym7vP5nSNCi8rEw7FRbaZcHX7Su1MA5wHR
	 NxhITCPzPgN2AuSGVF7A02JBd4Yz6iVnmzl/fDC5Qip9gz6seQwqJVrgfCAzFI4Xcl+dK
	 3nF4zgf86zwcJ8CtSNt/UiZnobQuc51E1pVa7cgkUmJi+c8c5io6Jw++ugwZ/A1rcHT3W
	 ksK4Zfr1I5Ev8UczYogc4gbW2Nmo4FVtZ678hosUyR72KbtY08WR30Z5aF+wA4y87AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409008;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zsA992iAT15s6y96AnsI+zyk0AHT0XQLx1U6fybdMm8=;
	b=2tOObhi1xUptwgBOkCrkd4AZ2F5BWPcW9CLnEYRXEDaQ6png2PqtJ1l5YcmmsciBq0xL
	 IQhdn4/14S+OYaOkm04BVToilhPgeh7TOc/n0tvWJXkERjNiKkOJ7QRjsp6tdsim28kiK
	 zJraXA8iv2BxhXvD1EmhmaXDhOrKgVyZ3vTT7CWI8SfDg1RI/tSNxElsk1PD59+R8n9FK
	 DzTISLvjD/zfX7OT+vsgBsqBzEPPALA29govzAMgZO3IXAXNM39ZGzWJzRbLZmI8Pk/Jw
	 pWnrI6hwBJGvmo0qf00LEPEszLX84w/baAyJbJ2BagXaxyq8REZDkivMx75HXVtwv/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJR2A4Fu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2F9606A322;
	Fri,  4 Dec 2026 18:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJR2A4Fu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F35C1F0093B;
	Fri,  4 Dec 2026 18:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409008;
	bh=zsA992iAT15s6y96AnsI+zyk0AHT0XQLx1U6fybdMm8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KJR2A4FuPkg857/tcg0gTp+75gJ4tPs9BneIjsdhxf/H+amXtJXx1pJfXg8yd4iT8
	 kyXhxK+lo2ecLhv3bvUcVvf/+3D/Sxr9naGKWcchDKZo89xKQUs42uwdHjU2c4vk/X
	 vU/DfwGYDffXWmcayrL8LDMnA5laSQ6MC3uxJu3m2jsTJW2uoQqwzj9fKn2x7BKr+U
	 eNPrKnK44h8KeRFfKsuJpr9vTqVO2zt7HTsTPUQNTFrhtwFNijwSZs+aPnkt/abUXc
	 UEYStMVfut3lf2CG4ZiYWYoNcxNkRGGsd363Y8R9plpmAKZvU2jjBSmfTznuxrOYLm
	 L43mzPxUO4fpQ==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] ASoC: hdmi-codec: Hold the lock while the ELD
 is updated or read
From: Mark Brown <broonie@kernel.org>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130034800.824934-3-rongh7426@gmail.com>
References: <20261130034800.824934-1-rongh7426@gmail.com>
 <20261130034800.824934-3-rongh7426@gmail.com>
Date: Fri, 04 Dec 2026 18:30:04 +0000
Message-Id: <179640900408.164407.1510327268483182681.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1105; i=broonie@kernel.org;
 h=from:subject:message-id; bh=4hM0XmMD2H8BfLAifa1SeLyD3C4KsfsyLIWBqmhkF+Q=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKF2dbGmB4yMOSe7vHtALPtSy1fIdZb29Zm63GpGv/68
 m1tlsbRjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEwkz5vhf7IFb7p1wKYlGfxz
 JX596i+6odq389Zt/Q1lWzpefhBy4mFkuCy+Z6J1Z1HuhxLHHSwZERb3JJ9pRU1rUXr9f3JVzun
 J7AA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> plugged_cb() rewrites hcp->eld and hcp->eld_parsed without taking
> hcp->lock, while the ELD control, the ELD proc file and hw_params read
> them without it too. Only startup() takes the lock. A reader that runs
> during a hotplug can see a half-copied or half-cleared ELD.

> @@ -526,7 +527,8 @@ static int hdmi_codec_fill_codec_params(struct snd_soc_dai *dai,
>  
>  	if (pcm_audio) {
>  		/* Select a channel allocation that matches with ELD and pcm channels */
> -		idx = hdmi_codec_get_ch_alloc_table_idx(hcp, channels);
> +		scoped_guard(mutex, &hcp->lock)
> +			idx = hdmi_codec_get_ch_alloc_table_idx(hcp, channels);

There's also other readers, in hdmi_codec_startup() we pass a pointer to
snd_pcm_hw_constraint_eld() which stores it and then causes it to get
parsed during later params handling.  We should probably take a snapshot
before handing over as constraints or something.  OTOH that's a
preexisting issue and this closes a bunch of the races which you were
actually able to trigger so probably we can fix that incrementally.

-- 
Mark Brown <broonie@kernel.org>
