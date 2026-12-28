Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426739;
	b=qgsBCJsbw0ySYl3YcrtUenZnh09I2gA7Xfosk+zrXmj/fQh//mNTB1+sWd3L8RssMdzS
	 SiVOYHCLm8jE7LkDQwum/5mNMHfpy26cRzbZppwghXdtTQvv3YfVgObop6zMvF7lxOHcQ
	 IRV1zG035IJuiikvAB2jgE20WSS7+mMOpfnHGj9z3clrZfU3Z5zph1daK8WivKS9zIj9p
	 mxGgN3CEwgKTWruhbHoHzZ6ZBjGEzQp6Heiqqs0KowBxPRi3qbYpd/hkTziT68DxkBEwG
	 rY8dBwB2zqG4qf5nAk6s5lHzxDGsjkQmhuu6kmZMn6h33vjGlA8jrsfDXQVYUTRtTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=py5lAVmSxAUySeE8CHDLMVRt2SD04W5yimzdoyDqLdQ=;
	b=mOaqR9ufXR0XeW0PJPEzZQEKmE+TXQiUsgs0xlIXgx8Z2dt0Z6qMfMblmUmy4DssNxIU
	 wRsPLnKGfaxIDU/F6Iy02zQD/TDbrSGVERrvmfAYcVMtzDrI3DQ2JxWh99ZzQgLEFkmrc
	 PxqexYffp+y1bbG/R4AQtji3bUjpPuU8hJTwvC4gcAvVOx661GdFDh9IV3HgB7Gx859KO
	 wFwNqxVh9e89VTLxZyOFn7N8jEFLQuxWbWLForJBggoVaORn/QHl2vYlUTZakoKC7PfD1
	 6UwItm/n1FEW376vwg8JEJ43HpswP1JFAR6r+yMAjWpkXei0JmUPP+2oecqEDQKsOAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qdyr85/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62068606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 02:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qdyr85/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299BF1F000D9;
	Mon, 28 Dec 2026 02:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426739;
	bh=py5lAVmSxAUySeE8CHDLMVRt2SD04W5yimzdoyDqLdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qdyr85/80pQ2gZ+iGivCReO5XK19ygxT1a1l26j2cDlRfoHcuuw11sRKTrBdjMlIa
	 Mr6PcbdKnS4z1wkAdV3+TC+dIEfFvAMh0269fzJASDb0xujpWJQBeqydbjP15oS0Yw
	 0MG12t0sH2N8jXAmqx5ii2wQypSTHnmICkaqDPo3zNtsWSfMj+AZ31k+jmSIRP+s7n
	 ZBS1sRzXDKNOycJpSbrqQD8lLjD7aV5A0CjADHrxajf3qvyGhpMPxcBysChoPR1OuE
	 yYlvBXpQw4TFCENpZzVimdLa7bibLjeynIRAT/b3+3NBhPR1lhAqV/jWzqeQb0q1Hu
	 QqnQ6jbb/r7SQ==
Message-ID: <sashiko-outbox-289946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] ALSA: hda/conexant: Fix speaker and headphone
 routing on Huawei MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xie Youtian" <xiedada@xiedada.net>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261228104533.54009-1-xiedada@xiedada.net>
References: <20261228104533.54009-0-xiedada@xiedada.net>
 <20261228104533.54009-1-xiedada@xiedada.net>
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
Date: Mon, 28 Dec 2026 02:58:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: hda/conexant: unsynchronized routing in
  cxt_mb16s_select_output()
- [Low] ALSA: hda/conexant: duplicate cxt_mb16s_select_output() via
  automute_hook
- [Low] ALSA: hda/conexant: speaker EAPD enabled before mux and GPIO1
  switch
--

commit 5e3b19639118525572c59fcaff56b8ef8dbb30a8
Author: Xie Youtian <xiedada@xiedada.net>

ALSA: hda/conexant: Fix speaker and headphone routing on Huawei MateBook 16s

This commit adds a quirk for the Huawei MateBook 16s (SN6140 codec) that se=
ts
explicit pin configurations for pins 0x16 and 0x17 and installs automute ho=
oks
to switch the shared DAC, EAPD, and GPIO1 routing based on headphone jack
presence.

Link: https://github.com/geniusinsanity/huawei-matebook16s-speaker-fix

> diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
> index 5b5250043a502..9ae49dc3d3e2e 100644
> --- a/sound/hda/codecs/conexant.c
> +++ b/sound/hda/codecs/conexant.c

[ ... ]

> @@ -888,6 +889,52 @@ static void cxt_fixup_matebook14_sn6140(struct hda_c=
odec *codec,
>  	cxt_mb14_route_unmute(codec);
>  }
> =20
> +/* Huawei MateBook 16s (SN6140): pin 0x17 ignores its own connection sel=
ect
> + * and follows pin 0x16, so both outputs share one DAC at a time.  The
> + * headphone tap is enabled only while GPIO1 is low.
> + */
> +static void cxt_mb16s_select_output(struct hda_codec *codec)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +	bool hp =3D spec->gen.hp_jack_present;
> +
> +	snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
> +	snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE,
> +			    hp ? 0x00 : 0x02);
> +	snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL,
> +				  hp ? 0x00 : 0x01);
> +	snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0x00 : 0x02, 0);
> +}

[Severity: Medium]
Can concurrent callers of cxt_mb16s_select_output() leave the speaker and
headphone routing stuck in an inconsistent state?

cxt_mb16s_select_output() reads spec->gen.hp_jack_present and issues six
separate HDA verbs without holding a lock, while cx_probe() enables
sync_write so cmd_mutex is released between each verb.  Its callers share no
common lock: snd_hdac_bus_process_unsol_events() runs cxt_mb16s_hp_automute=
()
unlocked, whereas automute_mode_put() holds only card->controls_rwsem and
runtime PM resume runs cx_init() -> update_automute_all() while in_pm lets
snd_hdac_power_up_pm() return immediately.

CPU0 (automute_mode_put)          CPU1 (unsol_work, HP plug)
cxt_mb16s_select_output()
  hp =3D hp_jack_present (false)
  write 0x16 EAPD 0x02
                                  snd_hda_gen_hp_automute()
                                    hp_jack_present =3D 1
                                  cxt_mb16s_select_output()
                                    hp =3D true
                                    0x17 EAPD=3D0, 0x16 SEL=3D0, GPIO1=3D0
  write 0x17 EAPD 0x02            <-- reverts routing to speaker
  write 0x16 SEL 0x01
  set GPIO1 0x02

A mid-sequence interleave can also leave 0x17 EAPD off with GPIO1 high (both
outputs disabled) or both outputs enabled on the shared analog line until t=
he
next jack event.  Serializing the hp_jack_present read and the routing verbs
with a mutex would prevent both outcomes.

[Severity: Low]
When switching to the speaker, does enabling pin 0x17 EAPD before updating
pin 0x16 CONNECT_SEL and GPIO1 cause a switching glitch?

When hp is false on headphone unplug, or on boot and resume right after
init_multi_out() sets pin 0x16 CONNECT_SEL to 0x00, pin 0x17 EAPD is enabled
while pin 0x16 is still routed to headphone DAC 0x10 and GPIO1 is still low.
Because sync_write is enabled, each verb waits for a CORB/RIRB round-trip,
exposing the active speaker amp to the wrong DAC and live mux/GPIO
transitions.

Disabling the inactive output gate first (0x17 EAPD off for headphone, GPIO1
high for speaker), updating 0x16 CONNECT_SEL and EAPD, and enabling the
active gate last would keep break-before-make ordering in both directions.

> +
> +static void cxt_mb16s_automute(struct hda_codec *codec)
> +{
> +	snd_hda_gen_update_outputs(codec);
> +	cxt_mb16s_select_output(codec);
> +}
> +
> +static void cxt_mb16s_hp_automute(struct hda_codec *codec,
> +				  struct hda_jack_callback *jack)
> +{
> +	snd_hda_gen_hp_automute(codec, jack);
> +	cxt_mb16s_select_output(codec);
> +}
> +
> +static void cxt_fixup_matebook16s_sn6140(struct hda_codec *codec,
> +					 const struct hda_fixup *fix, int action)
> +{
> +	struct conexant_spec *spec =3D codec->spec;
> +
> +	switch (action) {
> +	case HDA_FIXUP_ACT_PRE_PROBE:
> +		snd_hda_codec_set_pincfg(codec, 0x16, 0x03211020);
> +		snd_hda_codec_set_pincfg(codec, 0x17, 0x90170110);
> +		spec->gen.automute_hook =3D cxt_mb16s_automute;
> +		spec->gen.hp_automute_hook =3D cxt_mb16s_hp_automute;
> +		spec->dynamic_eapd =3D true;
> +		break;
> +	}
> +}

[Severity: Low]
Does installing both automute_hook and hp_automute_hook run
cxt_mb16s_select_output() twice on every boot, resume, and jack event when
Auto-Mute Mode is enabled?

cxt_mb16s_hp_automute() calls snd_hda_gen_hp_automute(), which invokes
call_update_outputs() -> cxt_mb16s_automute() -> cxt_mb16s_select_output()
whenever automute_speaker is set, and then calls cxt_mb16s_select_output() a
second time.

Installing only hp_automute_hook already covers boot, resume via
update_automute_all(), and headphone jack events without repeating the six
HDA verbs or adding the automute_mode_put() call path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228104533.5400=
9-0-xiedada@xiedada.net?part=3D1
