Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331688;
	b=A+S1rG2FtZpRVxgpWA89w9SCXMlK6J55UtE3SW34rju7RuRH/rOC4WxFQBceCKVYidFl
	 OICoZyGIcmuVytfPJJk94vzr/moEk+dC7zlKB2FlTxAT9Lk6cO69R/AHIrYEDp/0WsUNs
	 le5nt1Pixev3rhsov84OwQ4wB/ahraXwdx7DD1ba5ehoZ0+RFaLSEj9+qV0wBzq2J8wBb
	 /jzrG6nNPGdqkGQOofPb8dtHcJxDw36078Hs0nSuM0ZqNAdspr4bJDQegT3qZh3+p+Tt8
	 FHB39xPPADoUNi22ixTalj/fjmgqWr6u5wxEQSASpf0D9PEWiC67Mqksz4MFMMJyoFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wpf5KhwRkW50oSwqFgl694PMkC1Ix50WcaCa9YYDgiM=;
	b=Az7+dr8JmC8znLfzJinQuF3pEq6hP1RVkRkV00I/ABfhaK6XnmsOKIr0OhPnyGEU1y9u
	 s5N3j5Nc6SNv92AfpYvRTUEqbsQm8tsBtB1ODWcwI4S6ciY31IHlpNdtyPsgqq9rCkDr/
	 1lsePEJI3Sn66ls9W0/WbHHXrOC6DBN74ByIXP6XRCrDHVsBwkABJEcpf2np8TKbfaz03
	 FAe2TtdJKX9CQStkU2cXkGkCg+SoNqB/J0QiX42T/3mi+j1Dd5JEOo5Jq8w8F9BD4syHF
	 so2x/LxcXwrHVzyoZ3hqMdXJTM1CmGzi8rNPGa8eF3M4JBAmxm1nvB9Gv63zRW61gDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrxeWguT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC1F606A68A
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrxeWguT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D34371F0180B;
	Tue, 15 Dec 2026 10:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331687;
	bh=Wpf5KhwRkW50oSwqFgl694PMkC1Ix50WcaCa9YYDgiM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nrxeWguTCdNBHN4qHGWXA/fs0b1gdxZkZmS+KipugEprA9gQ2jHBBKZxb5OKeiHxf
	 GbS2atGOYFVPH75TwaP4XxRKL9EUGmkPl1z+whAs06CLX66PB6gCmFG+V4ZvzdT1o0
	 UtVDU8Ik3kNVBkdClmVMY0HiHLPBH9am/cJgS1Ruhqes+GrDhq50H8vreYBDlREqoh
	 7wwN80HzHKrvgpbHHA5wCuiq2esy3R3H4/fjI1CH4skgLkqIcTJoLejAPrdvFYXQHn
	 NRLYLxqSzsNBc3gqzaE/IjaLmp7cb3vS9q9k8VzXp8uEayKf00kNbycoANpaPaJNIv
	 esXAuynwLWXBw==
Message-ID: <sashiko-outbox-270420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] ALSA: hda/cs420x: Support headset mic type
 detection on MacBook8,1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shih-Yuan Lee" <fourdollars@debian.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215102627.12834-3-fourdollars@debian.org>
References: <20261215102627.12834-1-fourdollars@debian.org>
 <20261215102627.12834-3-fourdollars@debian.org>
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
Date: Tue, 15 Dec 2026 10:48:07 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: hda/cs420x: cs_init() desyncs hs_switch and
  hs_mic_present on resume
- [Medium] ALSA: hda/cs420x: UAF and list corruption in cs_remove()
  card->releasing race
- [Medium] ALSA: hda/cs420x: UAF on jack->input_dev during concurrent
  jack disconnect
- [Medium] ALSA: hda/cs420x: UAF in cs_suspend() racing with cs_remove()
- [Medium] ALSA: hda/cs420x: data race on pin 0x18 jack state with HDA
  core polling
--

commit 0c9d3de60463a062b0759d4a2809e5ab851740b1
Author: Shih-Yuan Lee <fourdollars@debian.org>

ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

This commit adds asynchronous CS4208 headset type detection and jack
reporting for the MacBook 8,1 combo jack headset microphone (pin 0x18),
along with suspend/resume handling and an SNDRV_DEV_JACK lifecycle
device to manage detection workqueue teardown.

> diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/c=
s420x.c
> index f515b5f5a6532..b5df0c35fece6 100644
> --- a/sound/hda/codecs/cirrus/cs420x.c
> +++ b/sound/hda/codecs/cirrus/cs420x.c

[ ... ]

> @@ -278,6 +324,447 @@ static const struct hda_verb cs4208_mb81_coef_verbs=
[] =3D {
>  	{} /* terminator */
>  };

[ ... ]

> +static void cs4208_mb81_sync_mic_jack(struct hda_codec *codec, bool repo=
rt)
> +{
> +	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec->mb81;
> +	struct hda_jack_tbl *jack =3D snd_hda_jack_tbl_get(codec, 0x18);
> +	bool present =3D READ_ONCE(mb81->hs_mic_present);
> +
> +	if (jack) {
> +		jack->pin_sense =3D present ? AC_PINSENSE_PRESENCE : 0;
> +		jack->jack_dirty =3D 0;
> +	}
> +	snd_hda_gen_mic_autoswitch(codec, NULL);
> +	if (report && jack && jack->jack)
> +		snd_jack_report(jack->jack, present ? jack->type : 0);
> +}

[Severity: Medium]
Does updating jack->pin_sense and jack->jack_dirty under mb81->hs_mutex
race with HDA core jack polling and reporting?

Neither snd_hda_jack_report_sync() (from cs_unsol_event()) nor
hda_jackpoll_work() (when jackpoll_interval is non-zero) holds hs_mutex.
Because jack_dirty shares a single unsigned int bitfield word in struct
hda_jack_tbl with jack_detect, phantom_jack, and block_report, plain
writes here also race with concurrent reads of block_report even when
jack polling is disabled.

When jackpoll_interval is non-zero (for example via jackpoll_ms),
hda_jackpoll_work() can overwrite pin 0x18's state mid-sync:

CPU0 (hs_detect_work)               CPU1 (hda_jackpoll_work)
cs4208_mb81_sync_mic_jack()
  jack->pin_sense =3D PRESENCE
  jack->jack_dirty =3D 0
                                    snd_hda_jack_set_dirty_all()
                                      jack->jack_dirty =3D 1
  snd_hda_gen_mic_autoswitch()
    jack_detect_update(0x18)
      read_pin_sense(0x18) -> 0
      jack->pin_sense =3D 0
      jack->jack_dirty =3D 0
      /* routes to Internal Mic */
  snd_jack_report(..., jack->type)  <-- reports Headset Mic plugged
                                    snd_hda_jack_poll_all()
                                      !jack->jack_dirty -> skips 0x18

Because pin 0x18 has no mechanical jack-sense switch, hardware pin sense
always reads 0, so every later poll tick sees old_sense =3D=3D 0 and skips
cs4208_mb81_mic_autoswitch().  Capture stays stuck on Internal Mic while
userspace is told Headset Mic is plugged until unplug/replug or resume.

[ ... ]

> +static int cs4208_mb81_dev_disconnect(struct snd_device *device)
> +{
> +	struct cs4208_mb81_data *mb81 =3D device->device_data;
> +
> +	/*
> +	 * Stay non-blocking here: azx_acquire_irq() can call
> +	 * snd_card_disconnect() synchronously under bus->core.cmd_mutex
> +	 * (and from hs_detect_work or while hs_mutex is held).  Signal stop
> +	 * and cancel any queued timer now; cs4208_mb81_dev_free() /
> +	 * cs_remove() drain hs_detect_work synchronously.
> +	 */
> +	WRITE_ONCE(mb81->hs_stopping, true);
> +	complete_all(&mb81->hs_stop_comp);
> +	cancel_delayed_work(&mb81->hs_detect_work);
> +	return 0;
> +}

[Severity: Medium]
Can cs4208_mb81_sync_mic_jack() use-after-free jack->input_dev if
pin 0x18's jack is disconnected while hs_detect_work is still running?

snd_jack_dev_disconnect() calls input_unregister_device(jack->input_dev)
before setting jack->input_dev to NULL, while snd_jack_report() reads
jack->input_dev without jack->input_dev_lock and passes it directly to
input_get_device().  Because cs4208_mb81_dev_disconnect() uses
non-blocking cancel_delayed_work(), an in-flight worker that has already
checked hs_stopping can race with jack teardown:

CPU0 (hs_detect_work)               CPU1 (snd_card_disconnect)
check !mb81->hs_stopping
                                    snd_device_disconnect_all()
                                      cs4208_mb81_dev_disconnect()
                                        cancel_delayed_work()
                                      snd_jack_dev_disconnect()
                                        input_unregister_device(input_dev)
cs4208_mb81_sync_mic_jack()
  snd_jack_report(jack->jack, ...)
    input_get_device(input_dev)     <-- use-after-free
                                        jack->input_dev =3D NULL

The same race occurs on codec unbind or module unload, where
hda_codec_driver_remove() calls snd_hda_jack_tbl_disconnect() before
invoking cs_remove() to drain hs_detect_work.

[ ... ]

> @@ -338,25 +825,75 @@ static void init_digital_coef(struct hda_codec *cod=
ec)
>  static int cs_init(struct hda_codec *codec)
>  {

[ ... ]

> +			if (!ready || sys_resume) {
> +				mb81->hs_switch =3D CS4208_HS_SW_HEADPHONE;
> +				mb81->hs_detected =3D false;
> +			}
> +			cs_vendor_coef_set(codec, CS4208_COEF_HSDET_CTL,
> +					   CS4208_HSDET_MANUAL_DIS);
> +			cs_vendor_coef_set(codec, CS4208_COEF_HS_SWITCH_CTL,
> +					   mb81->hs_switch);
> +			cs4208_mb81_sync_mic_jack(codec, ready && !stopping);

[Severity: Medium]
Does S3/S4 resume leave mb81->hs_switch and mb81->hs_mic_present out of
sync here?

When resuming from S3/S4 with a 4-pole headset plugged in, cs_suspend()
leaves hs_mic_present true, while cs_init() resets mb81->hs_switch and
CS4208_COEF_HS_SWITCH_CTL to CS4208_HS_SW_HEADPHONE (HS3+HS4 grounded)
without clearing hs_mic_present.  cs4208_mb81_sync_mic_jack() then routes
capture to grounded pin 0x18 and reports Headset Mic as plugged during
the debounce and detection window.

If the queued hs_detect_work then aborts on a bus read error or
snd_hda_power_up() failure, out_abort in cs4208_mb81_hs_detect_locked()
preserves hs_mic_present and restores mb81->hs_switch, leaving capture
permanently stuck on grounded pin 0x18 recording silence until an
unplug/replug or another resume.  Clearing mb81->hs_mic_present alongside
hs_switch when !ready || sys_resume would keep hardware and jack state in
sync.

[ ... ]

> @@ -1001,17 +1631,84 @@ static int cs4208_probe(struct hda_codec *codec)
>  	return 0;
>  }
> =20
> -static void cs_remove(struct hda_codec *codec)
> +static int cs_suspend(struct hda_codec *codec)
>  {
>  	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec ? spec->mb81 : NULL;

[ ... ]

> +	mutex_lock(&mb81->hs_mutex);
> +	cancel_delayed_work(&mb81->hs_detect_work);
> +	mb81->hs_seq++;
> +	cs4208_mb81_release_pm_locked(mb81);
> +	if (shutting_down)
> +		cs4208_mb81_reset_hs_state(codec, false);
> +	mutex_unlock(&mb81->hs_mutex);
> +	return 0;
> +}

[Severity: Medium]
Can cs_suspend() use-after-free mb81 and codec->spec if runtime
autosuspend races with cs_remove()?

__device_release_driver() drops its runtime PM reference via
pm_runtime_put_sync() before calling device_remove(), and
hda_codec_driver_remove() calls cs_remove() before
snd_hda_codec_cleanup_for_unbind() calls pm_runtime_disable().  Runtime
autosuspend on pm_wq can therefore enter cs_suspend() while cs_remove()
destroys mb81->hs_mutex and frees mb81 and codec->spec:

CPU0 (unbind / rmmod)           CPU1 (pm_wq)
__device_release_driver()
  pm_runtime_put_sync(dev)
  hda_codec_driver_remove()
    cs_remove()
                                hda_codec_runtime_suspend()
                                  cs_suspend()
                                    mb81 =3D spec->mb81
      mutex_destroy(&mb81->hs_mutex)
      kfree(mb81)
      snd_hda_gen_remove(codec)
                                    mutex_lock(&mb81->hs_mutex)
                                      <-- use-after-free
    snd_hda_codec_cleanup_for_unbind()
      pm_runtime_disable()

Locking a destroyed mutex and writing through freed mb81 can corrupt slab
memory or oops during unbind or module unload.

> +
> +static void cs_remove(struct hda_codec *codec)
> +{
> +	struct cs_spec *spec =3D codec->spec;
> +	struct cs4208_mb81_data *mb81 =3D spec ? spec->mb81 : NULL;
> +
> +	if (mb81) {
> +		if (mb81->snd_dev_added) {
> +			if (!READ_ONCE(codec->card->releasing))
> +				snd_device_free(codec->card, mb81);
> +			wait_for_completion(&mb81->dev_free_done);
> +		} else {
> +			cs4208_mb81_stop_detect(mb81);
> +		}
> +		mutex_destroy(&mb81->hs_mutex);
> +		mutex_destroy(&mb81->gpio_mutex);
> +		kfree(mb81);
>  		spec->mb81 =3D NULL;
>  	}
>  	snd_hda_gen_remove(codec);
>  }

[Severity: Medium]
Can this lockless check of card->releasing and call to snd_device_free()
corrupt card->devices and use-after-free mb81?

card->devices has no lock protecting traversal or deletion, and
cs_remove() (via sysfs unbind or module unload) can run concurrently with
azx_remove() -> snd_card_free().  First, card->releasing is still false
while snd_device_disconnect_all() walks card->devices with non-safe
list_for_each_entry_reverse(), so a concurrent snd_device_free() unlinks
and frees struct snd_device mid-traversal.

Second, there is a TOCTOU race with snd_card_do_free():

CPU0 (cs_remove)                    CPU1 (snd_card_do_free)
!READ_ONCE(card->releasing) -> true
                                    card->releasing =3D true
                                    snd_device_free_all()
snd_device_free(card, mb81)
  look_for_dev() -> dev
                                      __snd_device_free(dev)
                                        list_del(&dev->list)
                                        cs4208_mb81_dev_free()
                                          complete_all(&dev_free_done)
  __snd_device_free(dev)
    list_del(&dev->list)            <-- list corruption / double free
    cs4208_mb81_dev_free()          <-- runs concurrently with kfree(mb81)

Once the first dev_free signals dev_free_done, cs_remove() destroys the
mutexes and frees mb81 while the second dev_free is still executing
cs4208_mb81_stop_detect(mb81).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215102627.1283=
4-1-fourdollars@debian.org?part=3D2
