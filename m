Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200933;
	b=H9bGbHsRAWcJhUJ7q9HL3MrwaX3dHW+xd/Iw7iU+p4H+isaQpQvlLZuAtH+MNTrt6jb9
	 n9KyOEYEXAPc97RRauEPhMEUh+XHKCq97kaJ7gBtoUJ9Vt7nXRlhgiGMOCQJiMpmZJ9IM
	 KGFLtVJ0wbm/WZnr435vc9rMDErivX29x/97VlfC7m2h+Vrut+tPKMstnSKw3iUzNsDjj
	 Yjs7ysgX6253fbiV1VVmG4W3BdX0J+BpGf+w3rnlWVk4ugJSsRLS6nYXTVmu+Re8QE3oY
	 iySpvH1wBAFOPGM5yE5D/f6mS3lkXARJrBA5EGLF0OPj11tm8CZxRXcei11Y7e0oQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200933;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=i522vG6Y+RkwMYPUYWimTpicxUhGjoqDtceikyf7WRI=;
	b=A3F1wWoCt7Y2UKRDfaBAYzu1gA3PVmJsFKsRD0us9CTDjKl7NUEV/zN9spx5ASmXYQMK
	 95C/R4CIVZgbMYA5ASPB0A3e8A4UdeEzz0zfuMPlYLS2zhy0FUu3fPRfwCIopLxzxuBVX
	 +UO8rCFQE/u1dIc1J1I324b0+oMHc6Ff6TA44dSPR9q0j9+0Rd+nBDYlG0j4vGO/0JmK+
	 Asax6pJh6XStfd4T8r3SUg95TwSbL1tmmu0Cyv5xpYWqsOJmgvnNasp20uyF1IS4e36QH
	 /JBiLl2Rlo761EBkngH5w7ZtgX1kgBSFEbiR/p1qbhad4EMl12rSxjWXAiuWDIUh8yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+o60wBv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="r/Egz5N+";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+o60wBv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="r/Egz5N+";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3F5606A323;
	Wed,  2 Dec 2026 08:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3F5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+o60wBv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r/Egz5N+;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+o60wBv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r/Egz5N+
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D668B1FB48;
	Wed,  2 Dec 2026 08:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796200930; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i522vG6Y+RkwMYPUYWimTpicxUhGjoqDtceikyf7WRI=;
	b=j+o60wBvukLp9vvpMTAQ/yvtwvAMFdFpVGklLySSpZHQ7jK4esVyf1fqusqCVcNUVMZnAI
	nN6x4vjm5EMqtRnAXEpcvX7Q6tOCusXm6yxc8p2OszLYgCYMaIQgbIhuy3ibl9S7026jIA
	o82Y0ykCSovZJqdpW7c22nZw3li1LYs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796200930;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i522vG6Y+RkwMYPUYWimTpicxUhGjoqDtceikyf7WRI=;
	b=r/Egz5N+U6CfgvbMoqzMW4wC2L2KZpODbGMZZSBoWCHNv4JwnMkzydkQJX0taoZQwH4ybP
	nGMz+9JEyMbBr+BQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796200930; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i522vG6Y+RkwMYPUYWimTpicxUhGjoqDtceikyf7WRI=;
	b=j+o60wBvukLp9vvpMTAQ/yvtwvAMFdFpVGklLySSpZHQ7jK4esVyf1fqusqCVcNUVMZnAI
	nN6x4vjm5EMqtRnAXEpcvX7Q6tOCusXm6yxc8p2OszLYgCYMaIQgbIhuy3ibl9S7026jIA
	o82Y0ykCSovZJqdpW7c22nZw3li1LYs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796200930;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i522vG6Y+RkwMYPUYWimTpicxUhGjoqDtceikyf7WRI=;
	b=r/Egz5N+U6CfgvbMoqzMW4wC2L2KZpODbGMZZSBoWCHNv4JwnMkzydkQJX0taoZQwH4ybP
	nGMz+9JEyMbBr+BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7E0C013505;
	Wed,  2 Dec 2026 08:42:10 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id XvFBFeLZD2vKegAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 08:42:10 +0000
Date: Wed, 02 Dec 2026 09:42:10 +0100
Message-ID: <87qzg0xee5.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2 0/2] ALSA: 6fire: avoid resubmitting an active URB
In-Reply-To: <20261201113541.6237-1-25031212351@stu.xidian.edu.cn>
References: <87o6b5z4e0.wl-tiwai@suse.de>
	<20261201113541.6237-1-25031212351@stu.xidian.edu.cn>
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
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Tue, 01 Dec 2026 12:35:39 +0100,
YuanZhe Liu wrote:
> 
> The 6fire driver submits URBs from callbacks that do not own them, and the
> USB core complains when the URB is still queued:
> 
>   URB 000000003ec29e65 submitted while active
>   WARNING: drivers/usb/core/urb.c:379 at usb_submit_urb
> 
> There are two independent paths.  The MIDI output resubmits rt->out_urb
> after the stream was stopped while the previous transfer was still in
> flight, and the PCM capture handler unconditionally resubmits the
> playback URB paired with the capture URB that has just completed.
> 
> Both patches make the driver check whether the URB is still queued, as
> sound/usb/midi.c does with active_urbs, and leave the data to the
> completion handler instead of submitting an active URB.
> 
> v1 -> v2:
> - Clear rt->out also when the resubmission fails in the MIDI completion
>   handler; otherwise a later trigger(1) returns early at the rt->out
>   check and the stream stays stalled.  Pointed out by the Sashiko
>   review.
> 
> 
> YuanZhe Liu (2):
>   ALSA: 6fire: Don't resubmit an active MIDI URB
>   ALSA: 6fire: Don't resubmit an active PCM out URB

Applied both patches to for-next branch.


thanks,

Takashi
