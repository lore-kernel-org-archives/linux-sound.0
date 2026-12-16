Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435632;
	b=WBX3jFjJJoPuVJ+cTUtaCk5Lk3z9/j3b6JKc+ByIAtSQ2NBdn5dVnzw0kF8GzMmJQTft
	 ea/edLX5cvATLi7f+Aj/L39KbOEToWiZ3lcDBepM8RGMFnuOiZGJRx5G2IcJVEclAwcjc
	 ig8XcnfxbHXj+aS65QYJZ+bfhk3+2YxEZ1jgCIIuzlPwk3qXXthqJ1xiL1Ei44Om3MyzF
	 IKLYqD2nfW8yYQkReq1MahBQz/ACpWH50flW30JZRGtm7UlnsiuXTMTayXNbgRwJ/f+It
	 YwnMV1dfRcot8M/8BinpeB2kE45/WGSOsQ9e2P0gxezgk0ViZFPD/QA/WytE7EHLXlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fanlg9fF3EwdS3/d8Gw8OQNygX2Mqrw73munfedlrtM=;
	b=s/vWhOyHsmGLDV4FNJlFbSokZy5yRP5Vn+dg8MI+LNSVqTuw27qhFvwzioAEOTw8wvUm
	 iJ61t0jmHCOo5nd8gyobgvKyPa8N5BdFFYDgjGxNzU5PGxh5+t8hjzCggs4XkV9pUBB6R
	 B709DmtZ5GbLEbDDTYIEolOKk0zjFcARlTjLfWVn+jQ4iBZPh+HTjL0wcKWBDanMEhl/G
	 Zo4qJHBtVRd3h6ed4SEWbmQ+9YnHD5pK3t/FcGE7dEXSEgFdvA1eEn0sKA5cqZ6TyyVw0
	 0Z5gHBQYGnCcx1Gg07bZScxQpZSmOGCaOLZkDWhhCN+qTGmkrbDLADnsx3dKRu4gfhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLpp2Ne6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8AA606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 15:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLpp2Ne6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 754B41F00936;
	Wed, 16 Dec 2026 15:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435631;
	bh=Fanlg9fF3EwdS3/d8Gw8OQNygX2Mqrw73munfedlrtM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LLpp2Ne6WObYcxeKbywf9HjunGF0VW1zKCR1EF3vDCVnfbVzZqhKmjL5rzD6IEXXj
	 4yttOvoBg9GVu5LuWzt/CeNnCtfVce4Wrzu9VPH5tdZVuV67Ht+YTZaMvwmbv3cieQ
	 ay1Tw/zRvgFFjN1Ya9CBFRZRGAqH1Y/Z/8II2dSpjKv8S7Eqve8Q1rpVIOjZIWS0mu
	 4gjIgIVnmopEupf7DcImRvehtAdObz1nF5oICoGUFJMYh62u837vJlHM4V3ewo+Cqz
	 IVQM3tvZr17wHNnXyR/o5E2RMAW7aK/KX6MnpYYrPpW46A7G9CAgDGsA5qe8qM5/pJ
	 +0/PpEgHYTJcw==
Message-ID: <sashiko-outbox-273351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd937x: read the SoundWire port switches
 per channel
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGltbyBLw7ZubmVja2U=?= <mo@mowerk.net>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216153011.3599287-1-mo@mowerk.net>
References: <20261216153011.3599287-1-mo@mowerk.net>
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
Date: Wed, 16 Dec 2026 15:40:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: wcd937x: wcd937x_set_swr_port() skips
  master_channel_map updates
--

commit ff8d2b0aa695aef99f0a4c05ed2f3ee0c5bfbb09
Author: Timo K=C3=B6nnecke <mo@mowerk.net>

ASoC: codecs: wcd937x: read the SoundWire port switches per channel

This commit changes wcd937x_get_swr_port() and wcd937x_set_swr_port() to
track switch state from the per-channel bit in port_config[].ch_mask
instead of a per-port port_enable[] flag, and skips calling
wcd937x_connect_port() when the switch value does not change.

> diff --git a/sound/soc/codecs/wcd937x.c b/sound/soc/codecs/wcd937x.c
> index 2ae226fbc5d4f..a675882eb4f8f 100644
> --- a/sound/soc/codecs/wcd937x.c
> +++ b/sound/soc/codecs/wcd937x.c

[ ... ]

> @@ -1363,14 +1364,11 @@ static int wcd937x_set_swr_port(struct snd_kcontr=
ol *kcontrol,
> =20
>  	portidx =3D wcd->ch_info[ch_idx].port_num;
> =20
> -	enable =3D ucontrol->value.integer.value[0];
> +	enable =3D !!ucontrol->value.integer.value[0];
> =20
> -	if (enable =3D=3D wcd->port_enable[portidx]) {
> -		wcd937x_connect_port(wcd, portidx, ch_idx, enable);
> +	if (enable =3D=3D !!(wcd->port_config[portidx - 1].ch_mask & wcd->ch_in=
fo[ch_idx].ch_mask))
>  		return 0;
> -	}
> =20
> -	wcd->port_enable[portidx] =3D enable;
>  	wcd937x_connect_port(wcd, portidx, ch_idx, enable);
> =20
>  	return 1;

[Severity: Medium]
Can this early return skip updating wcd->master_channel_map[] for channels
that share a slave port and ch_mask?

In wcd937x-sdw.c, WCD937X_ADC2 and WCD937X_ADC3 share WCD937X_ADC_2_3_PORT
with BIT(0), but qcom,tx-channel-mapping can give them different
master_ch_mask bits (qcm6490-idp.dts maps ADC2 to BIT(1) and ADC3 to
BIT(0) on master port 1).

Previously, wcd937x_connect_port() still ran on the early-return path.
Now, enabling ADC2 Switch and then ADC3 Switch returns early without
setting ADC3's bit in wcd->master_channel_map[], which
wcd937x_get_channel_map() exports to SoundWire stream setup.

Disabling ADC3 after enabling ADC2 likewise clears the shared slave bit
so a later disable of ADC2 returns early and leaves ADC2's master bit
stuck.  Because wcd937x_get_swr_port() also reads only the shared slave
bit, alsactl store/restore replays ADC2 first and silently drops ADC3.

Checking the channel's bit in wcd->master_channel_map[] as well (or
tracking switch state per channel index) would avoid missing or leaking
master channel updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216153011.3599=
287-1-mo@mowerk.net?part=3D1
