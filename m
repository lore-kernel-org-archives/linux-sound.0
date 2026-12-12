Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100955;
	b=4wH2RT9SpeUvoKml3W2UpziVSK9k5mnPHMyWk5mF1ZF6COjXp/mDHgsJDDWPylnK2i+Q
	 MyDHr5PBnY742UnaUyInLcB+RtbBTgsIKUFtIZB0Vlf79gjXDo6oKxcKWiVrbYiKGPiqI
	 /aJ58OXZnlxYgFE63WHD0KamINppR5ZwFWWvwS/TuP89VISbcowTP0Kty8eMpN1EgqFXP
	 6x5qj0QzXZn3zZpOJTXmSTXoTxJK/9EdPIIjuK1ZYthIJLYYwHXtkNm+RAM+zGFFE5WWW
	 z/HjzGTN5gduS+4cMKBla992i9NCHovJFmOLnrSnx6tQ+wghtpuzQqmDj/Ralg3cSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GB8+V2FttfyIUUmLTUvBFA36VZq2OBYfBsS9AiJtmsc=;
	b=xmXkuwQOXTznD3bTj7ybWOGDf2unPoJ/VUDk0/kk3NJpXDRdiH0Mr3wXpIjo/WCT47G6
	 c8k8ybjXHbEu1v00hJf55OIzHFJvy6leVJ/Mj5jghEJvp5IbvE3SwPI0j8hvVEKuHPaCU
	 mfTKKdoEAAcSZtS7IittRo10Z6A1Qh4NKri9dV3uZIgVqc1WRxhO4tanBKNU3je9qHKpY
	 n2/8bCT6y00B37HkVa1M3dNqoxEZqib2nBmwuPF2Shiu0NzOMCNiENxDSaUeErwJ4oIAk
	 S7+BTI4R3lvA5j1XyFGZJ7IoG7nnmT/SRqQmK59RKlue4D2XwCKYcwou7HFM1GkYguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUT7pq2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68740606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 18:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUT7pq2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17011F00936;
	Sat, 12 Dec 2026 18:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100955;
	bh=GB8+V2FttfyIUUmLTUvBFA36VZq2OBYfBsS9AiJtmsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TUT7pq2DB7B3rrNbH4O/3Mps/yPstIWas3e4GIn17pTKdcrctCsVxOC9rddSQHc9L
	 4MUBmtlrgcB4Vqem8/Ku7LnCEH+blRofzDs5PirasXlA7j/IXua7hNF1KgJZaQDEr7
	 VHFH9lv9UTojpd2mtHTXAR3uZcCzH4cexPeBVOr5K9sZyV5Ea4S6e9i8zMzwqLAgDI
	 9K2zXAz3G8RZztVi9sdEzSVXETqvnZ8U/E+gIAnY36E8LNWLZponaWmXcUbz9vLFLt
	 ohH474P4Or3ZM6zFk3+hhtHKtVUPQaX0Gvgdk1MV/Jt8+5RM9TBjzwK8+YyEYwo+Gy
	 VcQJXHN4YB41A==
Message-ID: <sashiko-outbox-265906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/ca0132: Report the front headphone jack after
 a plug event
Reply-To: sashiko-reviews@lists.linux.dev
To: "J Sangster" <jdsangster24@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212183210.3119608-1-jdsangster24@gmail.com>
References: <20261212183210.3119608-1-jdsangster24@gmail.com>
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
Date: Sat, 12 Dec 2026 18:42:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: hda/ca0132: missing Signed-off-by trailer in commit
  message
- [Medium] ALSA: hda/ca0132: unlocked jack bitfield race in
  ca0132_unsol_hp_delayed()
--

commit 4d49abebbe2371360b4aef7d39606bbf23a988d0
Author: J Sangster <jdsangster24@gmail.com>

> ALSA: hda/ca0132: Report the front headphone jack after a plug event
>
> hp_callback() blocks the report of the jack that had the event until
> ca0132_unsol_hp_delayed() has switched the output, 500 ms later.  The
> callback is registered for both the rear and the front headphone jack,
> but the delayed work only unblocks the rear one.  So the first plug
> event of the front jack leaves its report blocked for good, and user
> space never sees a front headphone being plugged or unplugged, although
> the driver itself reads the jack and switches to it.
>
> Unblock both jacks.  Cards without a front headphone jack have no NID
> set for it, and snd_hda_jack_tbl_get() returns NULL then.
>
> Seen on a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) on
> kernel 7.0: the codec sends the unsolicited event for pin 0x10 and the
> pin sense reads 0x80000000 with headphones in the front panel jack, but
> the jack control of that pin stays off.
>
> The code was written with the help of an AI coding assistant (Claude).
>
> Fixes: 63177afc98a5 ("ALSA: hda/ca0132: Add pincfg for SBZ + R3Di, add fp=
 hp auto-detect")

[Severity: High]
This commit is missing a Signed-off-by: trailer, which is required by
Documentation/process/submitting-patches.rst to certify the Developer's
Certificate of Origin.

> diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
> index b7c97a0793bc6..252e2c14dff49 100644
> --- a/sound/hda/codecs/ca0132.c
> +++ b/sound/hda/codecs/ca0132.c
> @@ -4914,11 +4914,14 @@ static void ca0132_unsol_hp_delayed(struct work_s=
truct *work)
>  	else
>  		ca0132_select_out(spec->codec);
> =20
> +	/* hp_callback() blocked the report of the jack that had the event */
>  	jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
> -	if (jack) {
> +	if (jack)
>  		jack->block_report =3D 0;
> -		snd_hda_jack_report_sync(spec->codec);
> -	}
> +	jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
> +	if (jack)
> +		jack->block_report =3D 0;
> +	snd_hda_jack_report_sync(spec->codec);
>  }

[Severity: Medium]
Can clearing jack->block_report on unsol_tag_front_hp here race with a
concurrent front headphone unsolicited event on bus->unsol_work?

In struct hda_jack_tbl, jack_dirty and block_report are 1-bit bitfields
in the same unsigned int word, and neither ca0132_unsol_hp_delayed() nor
snd_hda_jack_unsol_event() holds a lock protecting the entry.

CPU0 (system_wq)                      CPU1 (bus->unsol_work)
ca0132_unsol_hp_delayed()             snd_hda_jack_unsol_event()
  /* rear jack event finished */
  read front jack bitfield word
    (jack_dirty=3D0, block_report=3D0)
                                        event->jack_dirty =3D 1;
                                        hp_callback()
                                          tbl->block_report =3D 1;
                                          schedule_delayed_work(...)
  jack->block_report =3D 0;
    /* writes back jack_dirty=3D0 */  <-- data race / lost jack_dirty
  snd_hda_jack_report_sync()

A non-atomic read-modify-write clearing block_report can overwrite
jack_dirty back to 0.  Because jack_detect_update() returns early when
!jack->jack_dirty, both snd_hda_jack_report_sync() and the rescheduled
ca0132_alt_select_out() then read stale pin_sense and miss the front
headphone plug or unplug transition.

Even without a torn bitfield write, if a front headphone event runs
hp_callback() after ca0132_alt_select_out() has finished for a rear
headphone event, the in-flight ca0132_unsol_hp_delayed() immediately
clears block_report on the front jack and reports it before its 500 ms
settling delay and output switch complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212183210.3119=
608-1-jdsangster24@gmail.com?part=3D1
