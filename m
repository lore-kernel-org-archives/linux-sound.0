Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820865;
	b=S4vdNnyhjwVlVAuAD1esBtOJnpRMZSejRB6Vqt4S/3/Iot5Tk+EWOhZ4oW2VkN3aGMo0
	 tWVKBBXZC+h1BlKnuS7JQTqp+ygEPi3+Lv+6ZqhEr3a7ig2L8eP7qKKmy8DgKlc/Rt5UE
	 beyeYZ5SagFngizuLoIK2pYFh2Bsj9BR5YqiRMhai1syEpw/D+NTpwslsKwdtGL+qoliK
	 EWumgvOunMYNmXC+9bABxsVrnToGA9E+rF7W7/0rejhcQaeS/G0p7tkO6AOGS6QnV0vAK
	 N/XSCk67FXzl2VSIr5v4aye9FxCT8FGqXd4/yj+n4KCwUshm+8F4pDTUtY9RuSEZXug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lJ72cpMtc85dVjp0eHp+2O+0DlGXuaaNB3Hk160/zWM=;
	b=Z5fXYZ/+8BLv3cSVDfaoCb4du8e3Kbloss/CcTs5qqtWgXSEs7dukzpvkNKOkJ9YXlWH
	 I2zGjcWeb73eDgjOirP9SmR10oXUMnoZulTxe9RfxA7ian0UuiIqc/Q03TBJw2sAwEGk6
	 986CnDz2SkGvRYod4SUcfjM3n92o1ncMHl7j3Z/hP1jDehamBYcW4E8zwNgGI2icdxhih
	 jZTIO7KgG7vgWe/9aqMW8PrmEUstiQIopsphqNMoRLWQ35P4Q1fitps7RbBRBjUffNZxM
	 wTqX1nwD2MTsmt/wwA5x/K1sa4ve2QtVQ9FSGMKNYG//yT0jXukd8pVlEYyOw250g3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AI/h72an";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA693606A33E
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AI/h72an
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7501D1F00A06;
	Wed,  9 Dec 2026 12:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820865;
	bh=lJ72cpMtc85dVjp0eHp+2O+0DlGXuaaNB3Hk160/zWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AI/h72anZYnx2OvCGtkvR91lt9bV/cejEb6HrRVCduNRtwr6dW4d8ecKHQftpyBgp
	 37eOe7iLicCctyZNJ2mWeI+s2xr/44z2gkVpfsQs6SDPegz2EmOIG7PktWUfMmeZvO
	 raykPoxXe7MtLEgL70xbx9YQ97UC8J4gss5gIL+asKTrTDXY/4sh62BuMfXEt83Q4B
	 ZEM+Pe63z/3dhdwMHHi961C6Ds0BbQJITHnRSndEtB2FY9ps/PQN0VhVk+rMs+oQNa
	 u9T7G9hJgfa7if9WCrgt6eo6rcSup9QwUvzO7SEWmyCZFrmIyE04talv/jTXboqUgB
	 OuDquZ4OE9HJg==
Message-ID: <sashiko-outbox-258756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] ASoC: rt5651: Don't disable the IRQ twice when
 disabling jack detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209-intel-jack-exit-v2-4-cb56a8ceec71@gmail.com>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
 <20261209-intel-jack-exit-v2-4-cb56a8ceec71@gmail.com>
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
Date: Wed, 09 Dec 2026 12:54:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rt5651: race between deferred resume jack enable and
  exit disable
--

commit 03ccac363f9260ae868e8d4db577a8359c3af5ed
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: rt5651: Don't disable the IRQ twice when disabling jack detection

This commit adds an early return in rt5651_disable_jack_detect() when
rt5651->hp_jack is NULL so that disable_irq() is not called when jack
detection is already disabled.

> diff --git a/sound/soc/codecs/rt5651.c b/sound/soc/codecs/rt5651.c
> index 1115a1b14d1dc..9983d81806cbe 100644
> --- a/sound/soc/codecs/rt5651.c
> +++ b/sound/soc/codecs/rt5651.c
> @@ -1971,6 +1971,9 @@ static void rt5651_disable_jack_detect(struct snd_s=
oc_component *component)
>  {
>  	struct rt5651_priv *rt5651 =3D snd_soc_component_get_drvdata(component);
> =20
> +	if (!rt5651->hp_jack)
> +		return;
> +
>  	disable_irq(rt5651->irq);
>  	rt5651_cancel_work(rt5651);
> =20

[Severity: Medium]
Can this unlocked check on rt5651->hp_jack race with
rt5651_enable_jack_detect() when the card is unbound after system resume?

snd_soc_resume() schedules card->deferred_resume_work asynchronously, and
snd_soc_card_cleanup_resources() calls snd_soc_link_exit() and frees
card->snd_card without cancelling or flushing that work.  Because nothing
serializes rt5651_enable_jack_detect() against
rt5651_disable_jack_detect(), card unbind can return early while resume is
still enabling jack detection:

CPU0                                 CPU1
snd_soc_card_resume_deferred()
  ...
    rt5651_enable_jack_detect()
      /* I2C writes; hp_jack NULL */
                                     snd_soc_card_cleanup_resources()
                                       snd_soc_link_exit()
                                         rt5651_disable_jack_detect()
                                           if (!rt5651->hp_jack) return;
                                       snd_card_free(card->snd_card)
      rt5651->hp_jack =3D hp_jack
      enable_irq(rt5651->irq)
      queue_work(..., &jack_detect_work)
  rt5651_jack_detect_work()
    rt5651->hp_jack->status          <-- use-after-free

If rt5651_disable_jack_detect() instead runs after rt5651->hp_jack is set
but before enable_irq() and queue_work(), disable_irq() runs first and
clears rt5651->hp_jack to NULL.  The later enable_irq() leaves the IRQ
disabled and rt5651_jack_detect_work() hits a NULL pointer dereference.

Cancelling card->deferred_resume_work before snd_soc_link_exit() in
snd_soc_card_cleanup_resources() and serializing
rt5651_enable_jack_detect() with rt5651_disable_jack_detect() would close
both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-intel-jack=
-exit-v2-0-cb56a8ceec71@gmail.com?part=3D4
