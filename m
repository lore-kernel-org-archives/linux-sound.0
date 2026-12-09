Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844686;
	b=XPCrWWfy7hxJyYE527wrCBXasOvJaSQLKY9wXKgpnjrvFTQI2zCM1mV5miG293JC4tm0
	 tO6EeM65RfIAaQmGcG7KXF5Sd2fYJskpfc/6x8iykDrYmIAWj5FHM2AEvqyF4dSh2SkQQ
	 kSe0fWmT2DPffkudO+gGnv4F7x0MrgzHr80iUMctw4o72X2Ch6xJ7O6lUcJtii+PMYhYZ
	 DfJucOQ9NkrdZz6oSYlHV0XTco74qFFJ5e9ek2ibZ7ujkDBteroIgJL6PcEVVmEKouVbx
	 mWORNKPWEVXE9s2dfOHf0DFEAnftcsA23Nh1jUT9LpHOndIsKKfaZHIaG0+vl5agxnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844686;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=yBPTsO57/M0zVUbWF7rsN09EVmzXHC21YSjvgtj4vOw=;
	b=QVdhb3vQysm/rlg9nym5JVf5R+/pxXoAwF5V60Ao56TX4VVMqAk2jVKhwlXcax30Zj/1
	 uh8L747bmdMy66A2q882HufM1Ne88FDqs17Z5qhvZeX2wtRMaQ5Z8sU+orMhpv+6t1TjH
	 gsRgdYL849fqHAUR9bfOSxeS8HWvxLJJS7lKdZeOGlCj76dNA0c001WyvhL4iA74yhCv3
	 kJjloZQdy84e8zwOghmy8OGVQVXvGl9/ZYk6THTE99Z4aLL5IZqKtO8JX9r3veUEjSnv5
	 bMFSIV88hj5WH8RF53evCfG7E69qQAX+f9hPwhdyM1VyMkHkumv6svwpm65hevIsU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ik5OC0hA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qm4WFMEj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=yDxfz5ka;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VhD3UZOg;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2636606A31A;
	Wed,  9 Dec 2026 19:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2636606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ik5OC0hA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qm4WFMEj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=yDxfz5ka;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VhD3UZOg
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id F192A1FB16;
	Wed,  9 Dec 2026 19:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796844684; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yBPTsO57/M0zVUbWF7rsN09EVmzXHC21YSjvgtj4vOw=;
	b=ik5OC0hAKYyjXH2IR9ymXBbR8NQ5+8rRmGhBJRDmK2Ri1CkO7YF372wUyct5y2wmMTmXvQ
	2PHwijN4iHR3VGxFp9hc0DV2c8sPf5YSDQHu6hv+aOI0fk94rviDxnhKXj97k8oDODBLMk
	BE89ofbt8x0k3hyOeR0kvzAnQAfbY4k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796844684;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yBPTsO57/M0zVUbWF7rsN09EVmzXHC21YSjvgtj4vOw=;
	b=qm4WFMEjncmf0qa1H69DiYZg0dPrMxqEfHzq+eCl5IbFhPuGsk3VPRBPbW+HAi5nqLlUVN
	OoOGWehiwJI2ylDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796844683; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yBPTsO57/M0zVUbWF7rsN09EVmzXHC21YSjvgtj4vOw=;
	b=yDxfz5kaXiaGvLmV2ag59hSgiXPOV0cuC5HWu+7kf/A/Wf9vWlpPgrR9kLYtymjAkKXpH4
	RNaKIvK6clBVzg7Mp4le5adxKvzqzPPP+ZtZH3bzQaNKdULdOXad4rjiSp4uL5BkasAMdZ
	MKlE8+2vXEwaJm0sk1/beKxLz88n8eQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796844683;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yBPTsO57/M0zVUbWF7rsN09EVmzXHC21YSjvgtj4vOw=;
	b=VhD3UZOgHkKrBjuaGZCH8U2H/9eWX9B4tFcNe0jJoolOpaynbmmAqqhHssrDBs+l5EysSD
	Fv49LAIFU6pyiTAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A56D6134C6;
	Wed,  9 Dec 2026 19:31:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id XAILH4usGWvmeAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 19:31:23 +0000
Date: Wed, 09 Dec 2026 20:31:23 +0100
Message-ID: <875wx29rp0.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: jasmeet.bhatia.us@gmail.com
Cc: tiwai@suse.com,
	perex@perex.cz,
	g@b4.vu,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Reset Blue Yeti firmware 0.20 after system resume
In-Reply-To: <13f862e10e6bdf53642cededd6d9dd81@gmail.com>
References: <20261118013948.73155-1-jasmeet.bhatia.us@gmail.com>
	<13f862e10e6bdf53642cededd6d9dd81@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_TLS_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80

On Wed, 09 Dec 2026 18:46:39 +0100,
jasmeet.bhatia.us@gmail.com wrote:
> 
> Hi Takashi,
> 
> Just following up on the patch since it's been about three weeks since
> the v2 submission.
> 
> I would appreciate any feedback on the revised implementation, and
> whether this deferred reset approach is acceptable in the USB audio
> driver.

I overlooked v2 due to the recent flood of patches, sorry.
Let me take a quick look...

> Thanks for your time and review.
> 
> Jazz
> 
> On Tue Nov 17, 2026 at 5:39 PM -08:00, jasmeet.bhatia.us@gmail.com wrote:
> > From: "Jasmeet (Jazz) Bhatia" <jasmeet.bhatia.us@gmail.com>
> > 
> > Blue Yeti Classic microphones (046d:0ab7, bcdDevice 0x0020) may
> > remain enumerated after system suspend/resume while capture fails with
> > -EIO.  USB resets, unbind/rebind and USB_QUIRK_RESET_RESUME do not
> > recover capture on this firmware.
> > 
> > Send the device-specific AudioControl SET_CUR command to restart the
> > Yeti's MCU and USB logic, allowing it to disconnect and re-enumerate.
> > Since the command disconnects the device, defer it to a freezable work
> > item after the last ALSA interface completes its system-resume
> > bookkeeping instead of sending it inline from the resume callback.
> > 
> > Keep a single work item in the card, avoid overlapping reset requests,
> > and serialize scheduling against the disconnect shutdown transition.
> > Drain the work item before ALSA resources are released.  On a failed
> > control transfer, allow a later system resume to retry while the device
> > remains connected, without immediately requeuing the running work.
> > Disable runtime autosuspend for the affected firmware so that a
> > runtime-suspended interface does not bypass this system-resume path.
> > 
> > On the affected device, five consecutive system suspend/resume cycles
> > caused automatic disconnect and re-enumeration, with capture working
> > without a manual replug.  Unplug/replug and suspend while unplugged
> > followed by reconnect were also tested. ftrace confirmed that the
> > firmware-reset worker completed in about 2 ms.
> > 
> > Signed-off-by: Jasmeet (Jazz) Bhatia <jasmeet.bhatia.us@gmail.com>
> > ---
> > v2:
> >   - Rebase onto ALSA commit 01f46c3244c9.
> >   - Use one embedded work item per card instead of dynamically
> >     allocating work and managing module references.
> >   - Queue after ALSA system-resume bookkeeping completes.
> >   - Synchronize reset scheduling with shutdown and drain work
> >     during disconnect.
> >   - Retry failed transfers on a later system resume.
> >   - Disable autosuspend only for the affected firmware.
> > 
> > v1: https://lore.kernel.org/lkml/20261021231754.16928-1-jasmeet.bhatia.us@gmail.com/
> >  sound/usb/card.c     | 17 +++++++++++++-
> >  sound/usb/quirks.c   | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++
> >  sound/usb/quirks.h   |  4 ++++
> >  sound/usb/usbaudio.h |  6 ++++++
> >  4 files changed, 87 insertions(+), 1 deletion(-)
> > 
> > diff --git a/sound/usb/card.c b/sound/usb/card.c
> > index 59979b7..e681cb8 100644
> > --- a/sound/usb/card.c
> > +++ b/sound/usb/card.c
> > @@ -756,6 +756,7 @@ static int snd_usb_audio_create(struct usb_interface *intf,
> >  	atomic_set(&chip->active, 1); /* avoid autopm during probing */
> >  	snd_refcount_init(&chip->usage_count);
> >  	atomic_set(&chip->shutdown, 0);
> > +	snd_usb_init_resume_quirk(chip);
> >  
> >  	chip->usb_id = usb_id;
> >  	INIT_LIST_HEAD(&chip->pcm_list);
> > @@ -767,6 +768,8 @@ static int snd_usb_audio_create(struct usb_interface *intf,
> >  	INIT_LIST_HEAD(&chip->mixer_list);
> >  
> >  	snd_usb_init_quirk_flags(idx, chip);
> > +	if (snd_usb_yeti_fw_020(dev))
> > +		chip->quirk_flags |= QUIRK_FLAG_DISABLE_AUTOSUSPEND;

So far, simple one-line additions that depend on the device.
They are ugly, but they can be cleaned up once when we introduce more
generic ways of quirk handling (e.g. via quirk_ops callbacks).

But...

> >  	card->private_free = snd_usb_audio_free;
> >  
> > @@ -1104,12 +1107,20 @@ static bool __usb_audio_disconnect(struct usb_interface *intf,
> >  				   struct snd_usb_audio *chip,
> >  				   struct snd_card *card)
> >  {
> > +	unsigned long flags;
> > +	bool first_disconnect;
> > +
> >  	guard(mutex)(&register_mutex);
> >  
> >  	if (platform_ops && platform_ops->disconnect_cb)
> >  		platform_ops->disconnect_cb(chip);
> >  
> > -	if (atomic_inc_return(&chip->shutdown) == 1) {
> > +	/* Exclude new reset work before waiting for pending work to exit. */
> > +	spin_lock_irqsave(&chip->resume_reset_lock, flags);
> > +	first_disconnect = atomic_inc_return(&chip->shutdown) == 1;
> > +	spin_unlock_irqrestore(&chip->resume_reset_lock, flags);
> > +	if (first_disconnect) {
> > +		cancel_work_sync(&chip->resume_reset_work);
> >  		/* wait until all pending tasks done;
> >  		 * they are protected by snd_usb_lock_shutdown()
> >  		 */

... here look too ugly.  The very device-specific code sneaked into
the generic core code.  This must be done somehow in a cleaner way.



> > @@ -1248,6 +1259,7 @@ static int usb_audio_resume(struct usb_interface *intf)
> >  	struct snd_usb_stream *as;
> >  	struct usb_mixer_interface *mixer;
> >  	struct list_head *p;
> > +	bool system_resume = false;
> >  	int err = 0;
> >  
> >  	if (chip == USB_AUDIO_IFACE_UNUSED)
> > @@ -1291,12 +1303,15 @@ static int usb_audio_resume(struct usb_interface *intf)
> >   out:
> >  	if (chip->num_suspended_intf == chip->system_suspend) {
> >  		snd_power_change_state(chip->card, SNDRV_CTL_POWER_D0);
> > +		system_resume = chip->system_suspend != 0;
> >  		chip->system_suspend = 0;
> >  	}
> >  	chip->num_suspended_intf--;
> >  
> >  err_out:
> >  	atomic_dec(&chip->active); /* allow autopm after this point */
> > +	if (system_resume)
> > +		snd_usb_apply_resume_quirk(chip);

Here also.  The quirk doesn't need to be applied only at that moment.
It's just a matter of your device.  Such a condition check should be
rather put inside the quirk handling itself.

So, the quirk could be applied before the above chip->system_suspend
handling, too.

> >  	return err;
> >  }
> >  
> > diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> > --- a/sound/usb/quirks.c
> > +++ b/sound/usb/quirks.c
> > @@ -11,6 +11,7 @@
> >  #include <linux/usb.h>
> >  #include <linux/usb/audio.h>
> >  #include <linux/usb/midi.h>
> > +#include <linux/workqueue.h>
> >  #include <linux/bits.h>
> >  
> >  #include <sound/control.h>
> > @@ -1708,6 +1709,66 @@ int snd_usb_apply_interface_quirk(struct snd_usb_audio *chip,
> >  	return 0;
> >  }
> >  
> > +/* Blue Yeti Classic firmware 0.20 stops capturing after system resume. */
> > +bool snd_usb_yeti_fw_020(struct usb_device *dev)
> > +{
> > +	return le16_to_cpu(dev->descriptor.idVendor) == 0x046d &&
> > +	       le16_to_cpu(dev->descriptor.idProduct) == 0x0ab7 &&
> > +	       le16_to_cpu(dev->descriptor.bcdDevice) == 0x0020;
> > +}
> > +
> > +/* The device-specific SET_CUR command reboots the MCU and USB device. */
> > +static void snd_usb_yeti_reset_work(struct work_struct *work)
> > +{
> > +	struct snd_usb_audio *chip =
> > +		container_of(work, struct snd_usb_audio, resume_reset_work);
> > +	static const u8 reset_cmd[] = { 0x00, 0x09, 0, 0, 0, 0, 0, 0 };
> > +	int err;
> > +	unsigned long flags;
> > +
> > +	if (atomic_read(&chip->shutdown))
> > +		return;
> > +
> > +	err = usb_control_msg_send(chip->dev, 0, UAC_SET_CUR,
> > +				   USB_DIR_OUT | USB_TYPE_CLASS |
> > +				   USB_RECIP_INTERFACE,
> > +				   0x0a00, 0x1900, reset_cmd,
> > +				   sizeof(reset_cmd), USB_CTRL_SET_TIMEOUT,
> > +				   GFP_KERNEL);
> > +	if (err && err != -ENODEV)
> > +		usb_audio_warn(chip, "Blue Yeti resume reset failed: %d\n", err);
> > +	if (err) {
> > +		/* Retry only on a later system resume if still connected. */
> > +		spin_lock_irqsave(&chip->resume_reset_lock, flags);
> > +		if (!atomic_read(&chip->shutdown))
> > +			chip->resume_reset_queued = false;
> > +		spin_unlock_irqrestore(&chip->resume_reset_lock, flags);
> > +	}
> > +}
> > +
> > +void snd_usb_init_resume_quirk(struct snd_usb_audio *chip)
> > +{
> > +	spin_lock_init(&chip->resume_reset_lock);
> > +	INIT_WORK(&chip->resume_reset_work, snd_usb_yeti_reset_work);
> > +	chip->resume_reset_queued = false;
> > +}
> > +
> > +void snd_usb_apply_resume_quirk(struct snd_usb_audio *chip)
> > +{
> > +	unsigned long flags;
> > +
> > +	if (!snd_usb_yeti_fw_020(chip->dev))
> > +		return;
> > +
> > +	/* Keep queueing atomic with disconnect's shutdown transition. */
> > +	spin_lock_irqsave(&chip->resume_reset_lock, flags);
> > +	if (!atomic_read(&chip->shutdown) && !chip->resume_reset_queued) {
> > +		chip->resume_reset_queued = true;
> > +		queue_work(system_freezable_wq, &chip->resume_reset_work);
> > +	}
> > +	spin_unlock_irqrestore(&chip->resume_reset_lock, flags);
> > +}

Better not to put things in quirks.c any longer.
I'm thinking of splitting the whole stuff and factoring out to each
quirk in a separate file.

> >  int snd_usb_apply_boot_quirk(struct usb_device *dev,
> >  			     struct usb_interface *intf,
> >  			     const struct snd_usb_audio_quirk *quirk,
> > diff --git a/sound/usb/quirks.h b/sound/usb/quirks.h
> > index 0a723c2..2b0ce93 100644
> > --- a/sound/usb/quirks.h
> > +++ b/sound/usb/quirks.h
> > @@ -15,6 +15,10 @@ int snd_usb_apply_interface_quirk(struct snd_usb_audio *chip,
> >  				  int iface,
> >  				  int altno);
> >  
> > +bool snd_usb_yeti_fw_020(struct usb_device *dev);
> > +void snd_usb_init_resume_quirk(struct snd_usb_audio *chip);
> > +void snd_usb_apply_resume_quirk(struct snd_usb_audio *chip);
> > +
> >  int snd_usb_apply_boot_quirk(struct usb_device *dev,
> >  			     struct usb_interface *intf,
> >  			     const struct snd_usb_audio_quirk *quirk,
> > diff --git a/sound/usb/usbaudio.h b/sound/usb/usbaudio.h
> > index c6d5921..1ef0f33 100644
> > --- a/sound/usb/usbaudio.h
> > +++ b/sound/usb/usbaudio.h
> > @@ -7,6 +7,8 @@
> >   *   Copyright (c) 2002 by Takashi Iwai <tiwai@suse.de>
> >   */
> >  
> > +#include <linux/spinlock.h>
> > +#include <linux/workqueue.h>
> >  #include <sound/core.h>
> >  
> >  /* handling of USB vendor/product ID pairs as 32-bit numbers */
> > @@ -43,6 +45,10 @@ struct snd_usb_audio {
> >  	unsigned int system_suspend;
> >  	atomic_t active;
> >  	atomic_t shutdown;
> > +	/* Protects reset queueing against concurrent device shutdown. */
> > +	spinlock_t resume_reset_lock;
> > +	struct work_struct resume_reset_work;
> > +	bool resume_reset_queued;
> >  	struct snd_refcount usage_count;
> >  	u64 quirk_flags;
> >  	unsigned int need_delayed_register:1; /* warn for delayed registration */

Here also you shouldn't add too much in this core structure.
If device-specific resources are needed, keep it in another object,
and put the pointer here (something in a generic form like
void *quirk_private_data), to be dynamically allocated / freed.


thanks,

Takashi
