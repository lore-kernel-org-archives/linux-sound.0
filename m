Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130815;
	b=KcycMZ7n0uFzqtfDO6DALSoKCAOKRSW+u8/AaVnBYpLY1HDcFijxUOyEiq+OTkIJJE7A
	 AhKaaEf9qEgtp7Fxgf1R3QFYRHxXjEcc3oK5Ka5Ox37h5hDgfj2B5Dz92coYeqbV39ebZ
	 wIQLDkosZaI7T/byPWk7ngFr09OIukoYl7xqdy+zCD5Y5B59FDzyzUwYzY2YKFDtTcuYA
	 wCyuKscSh3KpMapj2baXBGao0N+w9MfcNsDp8fsge4z3jEpBGzHa4kIJq/vIEkBZBKCEi
	 A3xlQv6qkgfnV3vNJfkzzngPMN4LdKD2/vm+w5GcuIEMea7tvNBsjLQ5MgUuLv4g/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130815;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=NGveSXH1p2vwVG1x2R+zsoPJJzoLaYqnuu91+NP0z9M=;
	b=4UOZlPEYdESA+DGCFD040BPQI73i9c5DzSm5X+m1Ck9uivcNrZA8y/KCaMeXqozMhEAF
	 a2m+1KAqJNnak3iYmFk6PrVrmacCNwqQXiO4LJFEo157KdW7x3Vzs9+EoULnVgjRTO8W1
	 /VzA7Pn1A9iXqRKpAJR9yvV1g3+bL+0lzm+58hLKDhLvBKa4bJ22ccVaTVQ3FUfPIqyo+
	 pPJk0L0h1Gvz0lZPlgZ00v2kO84k155sxLpIIBzAnfkbNfzILhY8IrcXIWaJbfQ70gTs9
	 kJh3J3JAKKOY42XhQb5s1cl/36++XFsz3w7rTYEKtO3xsmb+u6SDWf3c5kRcY8lxYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ViguCWYE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s4fkd+LS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ViguCWYE;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s4fkd+LS;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C16E606A31A;
	Tue,  1 Dec 2026 13:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C16E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ViguCWYE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s4fkd+LS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ViguCWYE;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s4fkd+LS
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 826FF1F82D;
	Tue,  1 Dec 2026 13:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796130812; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NGveSXH1p2vwVG1x2R+zsoPJJzoLaYqnuu91+NP0z9M=;
	b=ViguCWYE16TY0m0MOEc/a0HCvGugIBPm1PjhuniQya+EGNJxI7gYf378c4ZXutgeJi/hW2
	dHO2DPc0Sak3nlgwI3HgBz8pcxjyHGf84r6vxCqwoHOONHDI9RRy+loQKQJHiS1pZ0eHmd
	q4uY9CYMXdJo66y1O4nvGvF2snZQvpM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796130812;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NGveSXH1p2vwVG1x2R+zsoPJJzoLaYqnuu91+NP0z9M=;
	b=s4fkd+LSSTXeQA2QvjajoFaduVVEpJt1pkjfVkum4OgqMitjf1U6Q0IYUWg0WO8ZLgZuej
	FBjH6kW9stflirDg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ViguCWYE;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=s4fkd+LS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796130812; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NGveSXH1p2vwVG1x2R+zsoPJJzoLaYqnuu91+NP0z9M=;
	b=ViguCWYE16TY0m0MOEc/a0HCvGugIBPm1PjhuniQya+EGNJxI7gYf378c4ZXutgeJi/hW2
	dHO2DPc0Sak3nlgwI3HgBz8pcxjyHGf84r6vxCqwoHOONHDI9RRy+loQKQJHiS1pZ0eHmd
	q4uY9CYMXdJo66y1O4nvGvF2snZQvpM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796130812;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NGveSXH1p2vwVG1x2R+zsoPJJzoLaYqnuu91+NP0z9M=;
	b=s4fkd+LSSTXeQA2QvjajoFaduVVEpJt1pkjfVkum4OgqMitjf1U6Q0IYUWg0WO8ZLgZuej
	FBjH6kW9stflirDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4CD3E133F6;
	Tue,  1 Dec 2026 13:13:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hD7xCPzHDmv5fQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 13:13:32 +0000
Date: Tue, 01 Dec 2026 14:13:31 +0100
Message-ID: <87ecc1ywhw.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?GB2312?B?0Ozqz8/o?= <xuhx@hust.edu.cn>
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: ALSA: emu8000: pin the module while an emu8k PCM runtime exists (UAF)
In-Reply-To: <232891d8.4b87.1a2319194ee.Coremail.xuhx@hust.edu.cn>
References: <4c7f9772.192e1.1a17d5c2ed5.Coremail.xuhx@hust.edu.cn>
	<2026102727-data-sequel-ce41@gregkh>
	<232891d8.4b87.1a2319194ee.Coremail.xuhx@hust.edu.cn>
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
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 826FF1F82D
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Spam-Score: -12.51

On Tue, 01 Dec 2026 13:25:54 +0100,
ÐìêÏÏè wrote:
> 
> The EMU8000 wavetable sub-driver (snd_emu8000_synth, an snd_seq bus
> driver) creates a PCM device on the *host* sound card
> (snd_emu8000_pcm_new -> snd_pcm_new) from its probe, and its remove
> (snd_emu8000_remove, emu8000_synth.c:83-97) frees it again with
> snd_device_free(dev->card, hw->pcm) unconditionally.  snd_device_free()
> -> __snd_device_free() runs dev_disconnect (snd_pcm_dev_disconnect:
> stops the streams, unregisters the minor, releases pcm->open_mutex and
> returns) and then immediately dev_free -> snd_pcm_free() -> kfree of
> every substream and of the snd_pcm itself.  Nothing in that sequence
> waits for open fds: an fd on /dev/snd/pcmC*D1p pins only the *host
> card* module (try_module_get(pcm->card->module) in snd_pcm_open,
> pcm_native.c:2924) and modern driver-core removal runs the remove
> callback via driver_detach() even while fds are open.  The in-flight
> fd's later operations, and its final close(), then walk freed memory:
> snd_pcm_release() reads pcm_file->substream and substream->pcm
> (pcm_native.c:2976-2979), takes the freed pcm->open_mutex, and
> snd_pcm_release_substream() calls substream->ops->close, which points
> into the unloaded module's text (exec-after-unload).
> 
> Verified on mainline 7.3 with a KASAN kernel, QEMU/KVM x86_64 guest and
> a harness that replicates snd_emu8000_new()'s device-registration tail
> against a fake hw (mem_size>0, so the REAL snd_emu8000_probe() in
> snd-emu8000-synth.ko creates the real PCM via snd_emu8000_pcm_new()),
> then holds an OPEN fd across `rmmod snd_emu8000_synth`:
> 
>   - pure form (idle fd): 12 reports -- slab-use-after-free in
>     snd_pcm_release+0x3a/+0x4d (pcm_file->substream / substream->pcm),
>     slab-out-of-bounds in snd_power_ref_and_wait, plus
>     __wake_up_common/snd_refcount_put; Freed = kfree <-
>     snd_pcm_free_stream <- __snd_device_free <-
>     device_release_driver_internal (the rmmod detach path),
>     Allocated = snd_pcm_new_stream <- _snd_pcm_new <- snd_pcm_new <-
>     snd_emu8000_pcm_new [snd_emu8000_synth];
>   - orderly-teardown control (no fd open during removal): 0 reports;
>   - RUNNING fd + rmmod: 300+ further wild-access reports (the freed
>     timer/pcm overlap corrupts timer and IRQ structures; that flood
>     also involves the timer defect I am reporting separately for this
>     driver).
> 
> Any AWE32/AWE64 (snd-sbawe) system with snd_emu8000_synth loaded and a
> PCM fd open is affected; `rmmod snd_emu8000_synth` (or unbinding the
> seq device on the snd_seq bus) needs root, the fd side needs nothing.
> 
> The detailed description:
> 
> * Test environment / affected version (also reproduced on 7.4-rc5)
> 
>   Linux version 7.3.0 (gcc 13.3.0, GNU ld 2.42) #1 SMP PREEMPT_DYNAMIC
>   -- vanilla mainline 7.3 tree, unmodified sources, KASAN enabled,
>   QEMU/KVM x86_64 guest, CONFIG_SND_SBAWE=m + CONFIG_SND_SBAWE_SEQ=m
>   (the emulator only provides the ISA ports; the harness registers the
>   emu8000-synth seq device exactly as snd_emu8000_new()'s tail does,
>   skipping only the chip-detect probe that needs the real silicon --
>   the AWE32 DRAM-populated case sets mem_size>0 exactly as the harness
>   does).  The audited files sound/isa/sb/* are byte-identical between
>   the tested tree and the report baseline; line numbers below are from
>   7.3.
> 
> * Mechanism
> 
>   - snd_pcm_open() pins pcm->card->module only (pcm_native.c:2924);
>     emu8k_pcm_open() (emu8000_pcm.c:218-243) does not pin the
>     snd-emu8000-synth module that owns the pcm ops and data;
>   - snd_device_free() (device.c:130) -> __snd_device_free()
>     (device.c:69) runs disconnect then dev_free back-to-back; there is
>     no open-fd drain anywhere on this path (the full-card teardown
>     gets that from snd_card_disconnect_sync(), which the sub-driver's
>     independent removal bypasses);
>   - snd_pcm_free_stream() kfrees the substreams (pcm.c:826) and
>     snd_pcm_free() kfrees the pcm (pcm.c:863);
>   - contrast: the HDA codec driver does exactly the required wait
>     (snd_refcount_sync(&codec->pcm_ref) in hda_codec_driver_remove,
>     bind.c:165) before releasing its PCMs.
> 
>   The rmmod path works while fds are open because driver_detach() runs
>   the remove callback from module exit regardless of users (modern
>   driver core keeps no per-device module reference); the sysfs unbind
>   on the snd_seq bus reaches the same remove directly.
> 
> * Trigger model
> 
>   `rmmod snd_emu8000_synth` (root) while any /dev/snd/pcmC*D1p fd is
>   open, or unbind of the emu8000-synth seq device.  The fd side needs
>   no privileges.  The final close() of the fd always lands after the
>   free (deterministic), in-flight ioctls race it (probabilistic).
>   Consequence: slab use-after-free reads, UAF mutex lock, and a call
>   into the unloaded module's code through substream->ops->close.
> 
> * Reproducer (attached: awerace.c + awe_test.c) and results on 7.3 (also reproduced on 7.4-rc5)
> 
>   awerace.c registers the "emu8000-synth" seq device exactly as
>   snd_emu8000_new()'s tail does (snd_seq_device_new + ARGPTR), with
>   mem_size>0 so the REAL snd_emu8000_probe() in snd-emu8000-synth.ko
>   creates the REAL PCM (snd_emu8000_pcm_new -> emu8k_pcm_ops);
>   everything downstream -- probe, pcm_new, open, close, remove,
>   snd_device_free -- is genuine in-tree code.  awe_test holds the fd.
> 
>     # build
>     make -C <kernel-build-dir> M=$PWD modules
>     # guest (root):
>     insmod snd-emu8000-synth.ko      # after awerace in repro ordering
>     insmod awerace.ko port=0x2000 mem_kb=512 card_idx=1
>     ./awe_test idle 25 &             # OPEN fd, idle
>     sleep 3
>     rmmod snd_emu8000_synth          # snd_emu8000_remove with fd in flight
>     # the holder's exit close() then walks the freed pcm/substream
> 
>   Results (7.3, 8 vCPU): 12 reports in the pure form quoted above;
>   orderly-teardown control (same sequence, no fd): 0 reports.
> 
> * Fix
> 
>   Minimal, targeted first step: emu8k_pcm_open() pins
>   snd-emu8000-synth (try_module_get(THIS_MODULE)) once a runtime holds
>   a pointer into the module, emu8k_pcm_close() drops it.  With the fd
>   holding a module reference, `rmmod snd_emu8000_synth` returns EBUSY
>   instead of running snd_emu8000_remove() under the fd, which closes
>   the main rmmod trigger completely.  A complete fix for the sysfs
>   unbind path needs a pcm_ref-style wait (the pattern
>   hda_codec_driver_remove() already implements with
>   snd_refcount_sync(&codec->pcm_ref)); I am happy to prototype that
>   direction on request -- the reported pin closes the unprivileged-fd
>   exposure now.
> 
> 
> * Patch
> 
> --- a/sound/isa/sb/emu8000_pcm.c
> +++ b/sound/isa/sb/emu8000_pcm.c
> @@ -228,6 +228,14 @@
>  	rec->emu = emu;
>  	rec->substream = subs;
>  	runtime->private_data = rec;
> 
> +	if (!try_module_get(THIS_MODULE)) {
> +		kfree(rec);
> +		return -ENODEV;
> +	}
>  
>  	spin_lock_init(&rec->timer_lock);
>  	timer_setup(&rec->timer, emu8k_pcm_timer_func, 0);
> --- a/sound/isa/sb/emu8000_pcm.c
> +++ b/sound/isa/sb/emu8000_pcm.c
> @@ -248,6 +248,7 @@
>  	struct snd_emu8k_pcm *rec = subs->runtime->private_data;
>  	kfree(rec);
>  	subs->runtime->private_data = NULL;
> +	module_put(THIS_MODULE);
>  	return 0;
>  }
> 
> 
> 
>   Please keep me in Cc; I am not subscribed to the lists.

If it's reproducible with 7.4-rc5, please submit rather a proper fix
patch for upstreaming.


thanks,

Takashi
