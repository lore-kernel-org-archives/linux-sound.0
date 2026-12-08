Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719365;
	b=OeQLWO3zO1DV4RCcRtyUE1qHpO9ccJs0t1GUbY7wg0pwp8VQiN4qDrM1WstCT/5C90Bj
	 EVxbFl6V1gzIYSs/54aHFY6CUSJCedAlucO7MKEYyD4Rg5sV86eTdnJ30EZLep/gGjGh9
	 0znwKRcithG5u0iRpb83rm/60Jw+vC9W47tbCYEvhgzK7JSdLDhMAs/+MvRLAnKLjS6JP
	 ZLAqSGXShwnAGRa+ZqxlP12r0AoNN/kXJPwZZhQqhQ2lgzxobnLhjLn+IVDfwD8gErNTO
	 kMRfZBmWB+7CwMpWdRT//RVtpr3r2wuEHvNxz0JdKPX1wv/boXF2rv9gkHHqoW/T8Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719365;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=zaMQN8ECCSUJTsve2oNVpazIPEIGlfTYS+Js2juuu44=;
	b=HSL6+DhDqsE+ZA+DJDzpF5wU7+rSCK0iA6r5WHQn1bbC3vxGcOILskYG/jBArtN4ZJQj
	 KCC+RXQ0dmqpObgF6P43V4jGuUhvYuhkfrw+vffq7KsAMDoN8P3ylfyJd2w0mq37JhVf5
	 zRmxdG2SqgPVU6H9NaTVPKhUMRkFAC0FGSeBMXdDjQsrlS42zt8+AnpkYAuLJHy+gxTUO
	 52agPAJKCxkGtHDy2NYUZxerTgo5BcU1man+ERcyCTSVRirPgl41f1x8Cim7ChWs7DV2P
	 n68ZhoMFSSNt4aUcnlIqGtsk5ZZ9fRdxJ0E84at25HMCkZ93nYl6n/Qg2wsyrfZ1LGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LFOT8dLD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZZSTHxuU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LXvSEy3D;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5h7dkG3W;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93E4606A680;
	Tue,  8 Dec 2026 08:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93E4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LFOT8dLD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZZSTHxuU;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LXvSEy3D;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5h7dkG3W
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E307933A49;
	Tue,  8 Dec 2026 08:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719363; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zaMQN8ECCSUJTsve2oNVpazIPEIGlfTYS+Js2juuu44=;
	b=LFOT8dLDpBYXdyDrsEOx0RPWxayLkv2NcZy+r+EYr2Us7K5n+X9vAs71Wlb93w/D3mA3Y1
	4v6Q4jS4panKCz3ig957iUc1RtlQ0x+TVIYvzz3nuaPVAYcMoR8ny3LEv6TQOoLxI8Q7+S
	e2cfGBah5Z2zxGjTr0OMFG4x2CmqFK0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719363;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zaMQN8ECCSUJTsve2oNVpazIPEIGlfTYS+Js2juuu44=;
	b=ZZSTHxuUai8XOH068guOGoxD8PejKy/IPex27ak3XgI5cnfEVKr9PPRZEA7aZQpJv+RkOc
	0VhT0kvNwiXFhLDg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=LXvSEy3D;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=5h7dkG3W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719362; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zaMQN8ECCSUJTsve2oNVpazIPEIGlfTYS+Js2juuu44=;
	b=LXvSEy3DjT8BQwp9/XOg8wErq7x0LRR3gNPhBLDorkhP8uG85PUirsnagyhu25goeqAbQV
	Ilhqvl/kudOsMKlwIUIfpLv1V5FfEfhmi72sl6o+kWoncOTgxYlJP4G69huS7MfILwr9ID
	FC3rvzawuR18fmKqUt3sazRuU/a53GM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719362;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zaMQN8ECCSUJTsve2oNVpazIPEIGlfTYS+Js2juuu44=;
	b=5h7dkG3W/Jr9Y747EDyCuI19YZGuqqPbUDjrNPtPFPJLokNHXKD8OW5JsqrMbRee/49sXF
	hT677Kx6ubKEizCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 924CF134C6;
	Tue,  8 Dec 2026 08:42:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 5sUjHALDF2vZMwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:42:42 +0000
Date: Tue, 08 Dec 2026 09:42:42 +0100
Message-ID: <878q20p3i5.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: luob87709@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] ALSA: serial-u16550: shut down buffer_timer on teardown
In-Reply-To: <20261208044628.524-1-luob87709@gmail.com>
References: <20261208044628.524-1-luob87709@gmail.com>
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
X-Rspamd-Queue-Id: E307933A49
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Tue, 08 Dec 2026 05:46:28 +0100,
Bin Luo via B4 Relay wrote:
> 
> From: Bin Luo <luob87709@gmail.com>
> 
> In polling mode (uart->irq < 0), snd_uart16550_write_buffer() and
> snd_uart16550_io_loop() arm uart->buffer_timer to periodically drain
> buffered MIDI bytes into the UART FIFO.  However, the driver never
> synchronously shuts down uart->buffer_timer on teardown, and
> snd_uart16550_buffer_timer() does not check whether any substream is
> still open:
> 
> 1. snd_uart16550_do_close() runs while holding uart->open_lock and only
>    calls non-synchronous timer_delete(&uart->buffer_timer).  If
>    snd_uart16550_buffer_timer() is already executing on another CPU and
>    waiting on uart->open_lock, it acquires the lock after do_close()
>    returns, calls snd_uart16550_io_loop(uart) without checking the open
>    bits in uart->filemode, and can re-arm uart->buffer_timer if
>    uart->buff_in_count > 0.
> 
> 2. If snd_rawmidi_output_trigger() races with
>    snd_rawmidi_dev_disconnect(), SERIAL_MODE_OUTPUT_TRIGGERED (or
>    SERIAL_MODE_INPUT_TRIGGERED) can remain set when
>    snd_uart16550_output_close() (or snd_uart16550_input_close()) clears
>    only the OPEN bit, skipping snd_uart16550_do_close() and leaving
>    buffer_timer active while snd_card_free() frees uart->rmidi.
> 
> 3. When the platform device is unbound or the module is unloaded (or if
>    snd_card_register() fails after publishing the rawmidi device),
>    devres releases the sound card, UART I/O region, and struct
>    snd_uart16550 without ever calling
>    timer_shutdown_sync(&uart->buffer_timer), leaving an active timer on
>    freed memory:
> 
>      ODEBUG: free active (active state 0) object: ...
>        object type: timer_list
>        hint: snd_uart16550_buffer_timer+0x0/0xb0 [snd_serial_u16550]
>      Call Trace:
>       debug_check_no_obj_freed+0x4b7/0x600
>       __free_pages_ok+0x5c1/0xdc0
>       release_nodes+0xbe/0x120
>       devres_release_all+0x105/0x170
>       device_unbind_cleanup+0x76/0x260
>       unbind_store+0xd6/0xf0
> 
> Fix this by:
> - Checking SERIAL_MODE_INPUT_OPEN | SERIAL_MODE_OUTPUT_OPEN under
>   uart->open_lock in snd_uart16550_buffer_timer() so a late timer
>   callback returns immediately once all substreams have closed without
>   touching uart->rmidi or re-arming the timer.
> - Clearing uart->midi_input[substream->number] /
>   uart->midi_output[substream->number] first in the close callbacks and
>   clearing the direction's OPEN and TRIGGERED bits once no other
>   substream in that direction remains open (avoiding both the
>   disconnect race and premature teardown on multi-port adaptors).
> - Registering a devm action right after timer_setup() in
>   snd_uart16550_create() to call
>   timer_shutdown_sync(&uart->buffer_timer).  In LIFO devres order,
>   snd_card_register()'s trigger_card_free() closes all substreams and
>   clears the OPEN bits first, then snd_uart16550_timer_shutdown()
>   permanently shuts down buffer_timer before the IRQ, I/O port region,
>   and uart object are freed (including on snd_card_register() failure).
> 
> Tested in QEMU KVM (v7.4-rc4, KASAN + LOCKDEP + DEBUG_OBJECTS_TIMERS)
> against an emulated 16550A UART (port=0x2f8 irq=-1):
> - Reproduced ODEBUG: free active on unpatched v7.4-rc4 during
>   concurrent polling writes and sysfs unbind (with an mdelay(5) window
>   before del_timer() in do_close()); 0 ODEBUG/KASAN with this patch
>   under the same test.
> - Verified clean across 25 module load/write/unload cycles, 10 sysfs
>   unbind/bind cycles, and multi-substream concurrency (adaptor=4
>   outs=2 closing substream 0 while substream 1 remains active), with
>   0 KASAN, 0 ODEBUG, and 0 Lockdep warnings.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
