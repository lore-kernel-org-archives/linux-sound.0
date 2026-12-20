Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762511;
	b=n02TKuF6SFhiM0YDdlO1knSIxYIwPBIl9hm9p2Ye55Fc0H5ysROA46eJWIw3rkdNmo61
	 +KAJbZImGCSwUeGcj8lBRtfcgc+U+Glfj8Db1M5RoJbqKaSJo8vItkti35UaUyFLvjqDb
	 bBQ0OFmj34y8X8QlDfhOiwgpsy2EGCO5pPHA6XGsEeXw4SBPrSkNpNOeZDpR22PcDTBIu
	 uN0EFntVkBoCXcfXiw0B4wsoZZw3LAET3pm9vdb71dwoQwnawEJvdWwYHnbvlmTo1NDyD
	 9U6TjXyhfmfeGjLEy/Hsrd+Z3C8IHLZ9trJQo416XyxMie9TPFuIMNiMLyGJwO+OHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HiXKDTaEBTa3U49PbN7V5BJgJkuRDaGSTh4fgymkNUk=;
	b=1xIY6AopduSH25fsoFLLIX/S445IrWbjcsRVlWmTzRoR2CAJvBkpytNE4UBTg3cnSkJw
	 7h2rtS/AC8qMNWV1tuObkKvhApjuqjPVzU6BwMnfXqcKR2Ux+lKS4HTVRePRQbTIKmPGp
	 9XqBrJ7hBj2Fg6V7JjN662bgknDRjmjd69JMtpuImFwwT87R7vpdBKJ/hGWYgz4gJt0V6
	 KtMhzrxg0lpvSC/mX+0SOzkqif1oLIn7Mp8kNqEWqJTIsy9t0u4AMisXT/c/KNXQ4DxMM
	 Pogk4IQl0BenBvLI3FbX/K8hCDAtzPnP5j4WXD7vBe5UZu+MiJWZlGuWz/mZ2NhWzog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFx7nkyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2C6606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 10:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFx7nkyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45261F000D9;
	Sun, 20 Dec 2026 10:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762510;
	bh=HiXKDTaEBTa3U49PbN7V5BJgJkuRDaGSTh4fgymkNUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mFx7nkyMYYldAu/iTDg8sfIB2SqoGobahHPtWj+2O8pwQ7Ua5x3cdAQCOQoFsyg0Q
	 J4y/cahVL3DIdFZmFIVNGZ9AqJjM96arfDKrgPHWE04B8RXYRGE3+ZJ7eWqEWKJ0Os
	 W8pCFzcb9mx8U2x4FRENCnCx6tjuPoCpCHSmS6HuF3EVG3MwZ+WXOf3Sac2qZmBzUr
	 4M80ub+JRt9KHJ71CC5FdW4Ohgfp+vHoW+Byp/wzW97qNjiESJbRDWd9RwVxRbVdiF
	 khjCggWwScdHmZNuwT3WOH/RNOJNw6UMw6D+VDmiR6kwRt5FQVo7yXS3qv/VVfUqQf
	 LID+dpAHoWvuw==
Message-ID: <sashiko-outbox-280251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: simple-card: Remove additional devices on
 driver unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minase Ray" <nemu1.2500.o.o@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261220-simple-card-aux-remove-v2-1-ab937099b31a@gmail.com>
References: <20261220-simple-card-aux-remove-v2-1-ab937099b31a@gmail.com>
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
Date: Sun, 20 Dec 2026 10:28:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: simple-card: race clearing OF_POPULATED_BUS in
  simple_depopulate_aux()
--

commit a9cfdfcafdaafce101c596268f04665a4ce67bbd
Author: Minase Ray <nemu1.2500.o.o@gmail.com>

ASoC: simple-card: Remove additional devices on driver unbind

This commit updates simple_depopulate_aux() to destroy child devices
directly via device_for_each_child_reverse() and then clear
OF_POPULATED_BUS on the additional-devs subnode, instead of calling
of_platform_depopulate().

> diff --git a/sound/soc/generic/simple-card.c b/sound/soc/generic/simple-c=
ard.c
> index a033ab6e23776..555d66203b06a 100644
> --- a/sound/soc/generic/simple-card.c
> +++ b/sound/soc/generic/simple-card.c
> @@ -495,8 +495,17 @@ static int simple_for_each_link(struct simple_util_p=
riv *priv,
>  static void simple_depopulate_aux(void *data)
>  {
>  	struct simple_util_priv *priv =3D data;
> +	struct device *dev =3D simple_priv_to_dev(priv);
> +	struct device_node *node __free(device_node) =3D
> +		of_get_child_by_name(dev->of_node, PREFIX "additional-devs");
> =20
> -	of_platform_depopulate(simple_priv_to_dev(priv));
> +	/*
> +	 * The devices were created from the additional-devs subnode, so
> +	 * of_platform_depopulate() would not find them.
> +	 */
> +	device_for_each_child_reverse(dev, NULL, of_platform_device_destroy);
> +	if (node)
> +		of_node_clear_flag(node, OF_POPULATED_BUS);
>  }

[Severity: Low]
Can clearing OF_POPULATED_BUS after device_for_each_child_reverse() race
with a dynamic devicetree overlay and leave an orphaned platform_device?

device_for_each_child_reverse() sleeps while unregistering existing child
devices, and __of_changeset_apply_notify() drops of_mutex before calling
of_platform_notify():

CPU0                              CPU1
simple_depopulate_aux()
  device_for_each_child_reverse()
    of_platform_device_destroy()
      ... (sleeps)
                                  __of_changeset_apply_notify()
                                    of_platform_notify()
                                      OF_POPULATED_BUS still set
                                      of_platform_device_create(..., NULL)
                                        <-- orphaned parentless device
  of_node_clear_flag(node,
    OF_POPULATED_BUS)

Because the additional-devs subnode has no platform_device of its own,
of_platform_notify() registers the new device with a NULL parent under
platform_bus, so CPU0 never visits it during teardown.  The device stays
registered with OF_POPULATED set and prevents re-population under the card
device on rebind.

Since of_platform_device_destroy() does not inspect the parent subnode's
OF_POPULATED_BUS flag, clearing it on node before calling
device_for_each_child_reverse() closes this window during unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-simple-car=
d-aux-remove-v2-1-ab937099b31a@gmail.com?part=3D1
