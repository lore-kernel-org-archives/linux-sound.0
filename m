Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452522;
	b=yDcPSsBAkYUI/X86+qj0Sexmp1iFB4t3YBExjocTdSR+2I3Rv1avtqZPr/F+UttffraJ
	 Zceu/8FnSESHozkvNldFpdjHD+Vu3H0ioKn8HD/58vg2I9umX6N6iryYvEeQCdCcXJs8/
	 qQ4z3G90zrgoeXfcGNEmlpxpvLlxMMbyDDlV62NNr1ddHqLYDDTV7k2Es6jefADCFWOyf
	 fstHIUGZag751NrUeRA6MdAv7AI0RBUykhLebdyFaiP9/c8AwLWrbYwmpx6wVnOXJ9mhQ
	 1P5888L3gKazuepHJAPs7F2vp0jdffsbprMDmjPL2Qu8HSJ4ZPFDkIFKK3v+QYKPqvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452522;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=LzxPJq45POzGyqDurBLLnSQe3zCpE+IQqqySS/ysPmE=;
	b=kwcFetzjuBeuZTSa4DezNVmbp66ajFWfagH8+2G+gffNeqLTfYi1SKC1XybzV1ZTZT0B
	 qZusylnGKiMR/arr2vr6oS8LMhGEJctS9JBggSFBCDVrHdWxOffYjWSSf0f9X+H75i5vS
	 K/lsCScW79esLLt4H1bPnxKheoaVGX1RnmI/1hOL5BfWLkAJfQUN87oPTh78+MAYjskOi
	 SHqPKOpdG9gkSGMKaOyCwSPPaDH6W6kt+isuxOhnnWdckyJTqp6wUx79E4AD3mAxqbEnf
	 nYv8XPPJfPI7+KXmV/ldFlXQj8up9LiYLbIPx5rmMaHjEYce2oGkDT90El7KsisAHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qi9Ush0E;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cJkhPbMd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qi9Ush0E;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cJkhPbMd;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04680606A324
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 20:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04680606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qi9Ush0E;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cJkhPbMd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qi9Ush0E;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cJkhPbMd
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 129F91F747;
	Wed, 16 Dec 2026 20:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797452516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LzxPJq45POzGyqDurBLLnSQe3zCpE+IQqqySS/ysPmE=;
	b=Qi9Ush0Ef1o2XsSwaP+ASOGuQ/0l9hXLbxSP8ILXyGIRfsQEtr4WC+sGIEATVSlrC4Cxkt
	jS8RCXZ/talkHTonptqMITLq5wa9tGgaePZKA3DbXOphudCunp18JBj9T1+uPVYOIG5NmW
	WWi5hhuoAwcRxtn0/OD8yWmhfUJYds8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797452516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LzxPJq45POzGyqDurBLLnSQe3zCpE+IQqqySS/ysPmE=;
	b=cJkhPbMd8NOCdcf3QzwyfJpMlWxvm7Hx72dKQREa9E8f5a48JPLfrvKuxGuT0S6JSxMjVX
	pPoHY7ytA2rQ87Bw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Qi9Ush0E;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=cJkhPbMd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797452516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LzxPJq45POzGyqDurBLLnSQe3zCpE+IQqqySS/ysPmE=;
	b=Qi9Ush0Ef1o2XsSwaP+ASOGuQ/0l9hXLbxSP8ILXyGIRfsQEtr4WC+sGIEATVSlrC4Cxkt
	jS8RCXZ/talkHTonptqMITLq5wa9tGgaePZKA3DbXOphudCunp18JBj9T1+uPVYOIG5NmW
	WWi5hhuoAwcRxtn0/OD8yWmhfUJYds8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797452516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LzxPJq45POzGyqDurBLLnSQe3zCpE+IQqqySS/ysPmE=;
	b=cJkhPbMd8NOCdcf3QzwyfJpMlWxvm7Hx72dKQREa9E8f5a48JPLfrvKuxGuT0S6JSxMjVX
	pPoHY7ytA2rQ87Bw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DADC413408;
	Wed, 16 Dec 2026 20:21:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LrCmMePyImt5BgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 16 Dec 2026 20:21:55 +0000
Date: Wed, 16 Dec 2026 21:21:55 +0100
Message-ID: <87wlp9yo0s.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sasha Levin <sashal@kernel.org>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: seq: Send the UMP client name change event in atomic mode
In-Reply-To: <20261216155411.898456-1-sashal@kernel.org>
References: <20261216155411.898456-1-sashal@kernel.org>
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
X-Rspamd-Queue-Id: 129F91F747
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -12.51

On Wed, 16 Dec 2026 16:54:10 +0100,
Sasha Levin wrote:
> 
> A USB MIDI 2.0 device whose Endpoint name is 64 characters or longer
> makes the kernel take a sleeping lock in atomic context each time it
> sends an Endpoint info, device info, name or product id message after
> probe, for example in reply to an Endpoint Discovery request from user
> space, as long as some client is subscribed to the sequencer System
> announce port.
> 
> These stream messages are handled in snd_ump_receive(), which the USB
> driver calls from the URB completion handler with ep->lock held.
> seq_ump_notify_ep_change() sends the UMP EP change event in atomic mode,
> but when the UMP name differs from the sequencer client name it sends
> the client change event through snd_seq_system_client_ev_client_change(),
> which is not atomic, so __deliver_to_subscribers() takes the
> grp->list_mutex rwsem. The sequencer client name is 64 bytes and the
> rawmidi name 80, so for a long Endpoint name the two never match and
> every such message hits this. A device that renames itself hits it once.
> 
>   BUG: sleeping function called from invalid context at kernel/locking/rwsem.c:1708
>   in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 0, name: swapper/0
>   preempt_count: 102, expected: 0
>   locks held by swapper/0/0: 2, on CPU#0:
>    #0: ffff88800c8b68a8 (&ep->lock#2){..-.}-{3:3}, at: input_urb_complete+0x69/0x2d0
>    #1: ffffffff9405d7f8 (ump_seq_srcu){...-}-{0:0}, at: seq_notify_ep_change+0x3d/0x130
>   Call Trace:
>    <IRQ>
>    dump_stack_lvl+0x54/0x70
>    __might_resched+0x339/0x490
>    down_read_nested+0x28/0x320
>    __deliver_to_subscribers+0x140/0x660
>    snd_seq_deliver_event+0xf9/0x420
>    snd_seq_kernel_client_dispatch+0x13b/0x2f0
>    snd_seq_system_broadcast+0x83/0xb0
>    seq_ump_notify_ep_change+0xd4/0x130
>    seq_notify_ep_change+0xd0/0x130
>    snd_ump_receive+0x126e/0x2610
>    input_urb_complete+0x159/0x2d0
>    __usb_hcd_giveback_urb+0x223/0x370
>    dummy_timer+0xab3/0x3e00
>    __hrtimer_run_queues+0x474/0x940
>    hrtimer_run_softirq+0x186/0x440
>    handle_softirqs+0x263/0x810
> 
> seq_ump_notify_ep_change() is only called from the UMP input path, so
> send the client change event in atomic mode, like the UMP EP change
> event right before it.
> 
> Found while reading the code around a lockdep report from slockdep.
> 
> Fixes: 3ab4a3199c78 ("ALSA: seq: Notify UMP EP and FB changes")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Applied to for-next branch now.  Thanks.


Takashi
