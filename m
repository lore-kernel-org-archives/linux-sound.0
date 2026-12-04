Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376713;
	b=IfVJDwm4Fe72BYnG9jcJzPq6bw9UGWhYGZzz8uB7akVhFhYtXg7cCwO9bzpWAIe8azwK
	 y+t7zql9ehMku30IBa4nqRUCedn77TuhMLpTqLZj43MbCytHDkNhaXNd0L6SCXVvTeROo
	 wAS2BeEyRmq0YVzaBTcCe56bcjIohVOuBNzKR3vhKiBiH5vJMR+7HasPGAtYukLtnEno6
	 /zU5sjQlxBZuAtg0fAM/MyAB+kRATzB2iluknPGnZjw1j3V8O8luov2IglFjPjWev5/yT
	 9IxpqOibVOr8aJnBFp0+ZYLlitoSuP1g1/JZs3AaST4PjtRfYrrFb4bqeNawQ7r99gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376713;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=flLi9s0IkA8+noOOXbTifdYP6hkyJXkynuBb8ZwHtYM=;
	b=ZhS7jyGRE4U+v9RhXeoo+rlyjeNS8487o/UlgvKad+0XmhpcSUtR+jo6weVy9awiIQsg
	 seze8MxHxrC5nsWfQHo8VeIBMf9iOZk5a7KtnLfMan73cB9vf4WS/I1eisx2jdD/ZuZzO
	 enqcI89/U1DcOso6Jdfny+fjLEqAbmBkLPjoqaWIpi5zY38b0RHIiKGQ0WQxqos401gMu
	 qVokb031Z0atzcFYPF8fWoUTx/PtE9YARf7UwjL2O9xE8vkGRMGR43TbxFLxsmVGz03li
	 74aMP8kfVHxq44NhR5BhA5M1tVAj8wJrs8IIHCbPvsbOS5jrg4DO3qEYnTRwhvc5idw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="l/iE6EE3";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j4e7aYcL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iMlgjtzV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2R6LFTCA;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66314606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 09:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66314606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=l/iE6EE3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j4e7aYcL;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iMlgjtzV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2R6LFTCA
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5E78037467;
	Fri,  4 Dec 2026 09:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796376710; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLi9s0IkA8+noOOXbTifdYP6hkyJXkynuBb8ZwHtYM=;
	b=l/iE6EE3z/0KhCNCYLqtGfpg7ic2oXBmGQ6JLfS0E9ScpekEobm3PV0AzAxxRZJU8AtlB0
	D7fjyfdrIrWsmTBPxQZ4U1Ja9mga/z2YXxhKvGPEhJufnLK1udEL7nn2IyO7YJpQ1rmUTa
	A4+4B9v0tCxl40H/+Hwtk/XmfQniDT0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796376710;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLi9s0IkA8+noOOXbTifdYP6hkyJXkynuBb8ZwHtYM=;
	b=j4e7aYcLvOH+LRMDYnsc5HzUxnoez5ShDPN3eD2xw7JJlGVUJgKbTWBeCUcz89r/f0FtfV
	dB0xfHk+9sYQg4Dg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=iMlgjtzV;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=2R6LFTCA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796376709; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLi9s0IkA8+noOOXbTifdYP6hkyJXkynuBb8ZwHtYM=;
	b=iMlgjtzVGt+auhoLSZ1v3qnjKMYIAr5gN9cg7SsReTaHJ2LiJhEdnEtcVOAdCSsszEMbw3
	6T4+Ya3hKfWbVVZP1dZhUVj4ykYOVUFYrm9lVSb3wvosXkfZbbLRPSXzUh1pqhZu9DDGDH
	X0bJBqPyccFgF4YpJJ/5EEQ7y9yHsd4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796376709;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLi9s0IkA8+noOOXbTifdYP6hkyJXkynuBb8ZwHtYM=;
	b=2R6LFTCACWHDMppU/Ep9rItZBm5rYgldSO8hJPDbZOIdoXpKj9G1LKePDDhFxjOO61PwyD
	Lx2uGUKQ7MBQriCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1A29A1352B;
	Fri,  4 Dec 2026 09:31:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VXPrN4SIEmt8GAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 09:31:49 +0000
Date: Fri, 04 Dec 2026 10:31:48 +0100
Message-ID: <87h5gttmrf.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Guillermo Guzman <chemoskabron@gmail.com>
Cc: linux-sound@vger.kernel.org,
	tiwai@suse.de
Subject: Re: [REGRESSION] snd-usb-audio: Creative Sound Blaster X4 (041e:3278) probe hangs after hot-replug on 7.3.6; works on 6.18.65-1 LTS version
In-Reply-To: <CAO1WSxYWkO0cjVddbt8mfk4pZH1wq3BKX_6iS3UFEmuWbvxyDQ@mail.gmail.com>
References: <CAO1WSxYWkO0cjVddbt8mfk4pZH1wq3BKX_6iS3UFEmuWbvxyDQ@mail.gmail.com>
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
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 5E78037467

On Wed, 02 Dec 2026 23:57:19 +0100,
Guillermo Guzman wrote:
> 
> 
> Hello,
> 
> After hot-replugging my Creative Sound Blaster X4, snd-usb-audio's
> probe hangs for minutes, blocking other USB audio probes and
> eventually hanging system shutdown. The same device works when connected
> at boot, and hot-plug works normally on the 6.18.65-1 LTS version (linux-cachyos-lts).
> It worked on an earlier kernel (exact version unknown) and also noticed the usb plug/unplug notification is gone (on LTS kernel, the notification appears as usual).
> 
> Device: Creative Sound Blaster X4, USB ID 041e:3278, bcdDevice 10.60
> Enumerates as full-speed (12M) on the xHCI controller <1022:43d5 from lspci>
> Bad kernel:  7.3.6-3-cachyos
> Good kernel: 6.18.65-1 LTS version
> 
> Steps:
> 1. Boot with the X4 connected: works.
> 2. Unplug and replug the X4 (tried 3 different cables, 3 different ports
>    incl. USB 2.0 and 3.0, and with the monitor's USB hub disconnected).
> 3. The card never appears; System Settings freezes; reboot hangs.
> ModemManager is not running.
> 
> dmesg after replug:
> usb 1-1: parse_audio_format_rates_v2v3(): unable to retrieve number of sample rates (clock 35)
> usb 1-1: 12:3: failed to get current value for ch 0 (-110)
> usb 1-1: 12:3: cannot get min/max values for control 2 (id 12)
> usb 1-1: Warning! Unlikely small volume range (=1), linear volume or custom curve?
> usb 1-1: [12] FU [IEC958 In Playback Volume] ch = 2, val = 0/1/1
> usb 1-1: 13:3: failed to get current value for ch 0 (-110)
> 
> Stuck tasks (D state), from /proc/<pid>/stack:
>  kworker/14:2+usb_hub_wq:
>   usb_start_wait_urb -> usb_control_msg -> snd_usb_ctl_msg
>   -> snd_usb_mixer_set_ctl_value -> get_min_max_with_quirks
>   -> __build_feature_ctl -> parse_audio_unit -> snd_usb_create_mixer
>   -> usb_audio_probe -> usb_probe_interface -> ... -> hub_event


Hmm, here something going nut: I don't see how __build_feature_ctl()
would jump to parse_audio_unit() ->  snd_usb_create_mixer() ->
usb_audio_probe()...

It's probably some wrong quirk chain, but currently no idea yet.

>  kworker/15:0+usb_hub_wq (hung-task warning after 122 s):
>   __mutex_lock -> usb_audio_probe -> ... -> hub_event
>   (appears to wait on a mutex held by the probe above)
> 
> lsusb -v -d 041e:3278 output is attached below (captured on the working
> kernel).
> 
> Happy to test patches or bisect if useful.

Yes, please go ahead with bisection.  We need to narrow down to get a
rough idea at first.


thanks,

Takashi
