Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111654;
	b=cAAIZKQVXluzXtovg0xRJM+fDW/LVvwd2uMT/Mk7sjj+YX0/AaJz+vKbjHF1KI5EcQUv
	 Joz9HpS145PHKz33JP7mELPAwp/fetxdvs0vGp56pB6P2JSaR963Dq2cIkOKk3tJucwjZ
	 jHFms9eyKnwpKAF9L316TnYaAw+RM0/ZI1sIkAZl5sQk1OOt0hUHW/QRX9P3rfqyd70UN
	 e6w1tbXmJSL5y7257gkoNNHCiG5s748SdKvidCoZ8pt/3gRCEzygBXi/JrxbpMBFXaJXz
	 G1NrRAMt6hIbkEzrVWZo5TGK4QaHId8PcXaWTD3k9Tocqa+lWBcvucLBI4s/JZdvFwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111654;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=uIPqw4usoppgrM/6S0/lc1eh2eO3PU0/QSuqaDVTyyc=;
	b=qY6O/LieSNBFV1aZA2EoJ5f7LIF5uHikpgbdPb2asNvWL7gDIgnvrkAGZm/QOcBAFZdp
	 gQELVmOCbB76UlsDl+2HhP6WMRlR2i6bard7/U1KAJoaZ0oox0hFfQMI5adTb4laHGC4i
	 iW/JWE0ehSraXrFzHIP1RK/aI/25mYFawSR/zGkfaFzgqsyh3MdaBGwrZBT882yyDFO6D
	 607USc4WoOIgpukUH0NBIaq6XmI4V24mJ9JY+ZJa8YmlBvr+D/AxIIyP0dVoy86x6HYtf
	 Lcq/Tx1igWHifpHXX2NN7zXR4NOTI5K2yBktLMl8+JjOndt4yNn2E3ij7x8LqKBBQ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=15ou9FaH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uQFhHCMI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=15ou9FaH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uQFhHCMI;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF70606A31A;
	Tue,  1 Dec 2026 07:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=15ou9FaH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uQFhHCMI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=15ou9FaH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uQFhHCMI
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 614DA1F78A;
	Tue,  1 Dec 2026 07:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111652; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uIPqw4usoppgrM/6S0/lc1eh2eO3PU0/QSuqaDVTyyc=;
	b=15ou9FaH6eTXleyJZgAmVVGw1rhLzAmJz7ciR9cg6UgNHjXPXmdDpG0rUfo/52GgNPyck7
	VdT/uDFFWrRNZq6xgCXb1Snl7zKVrqQhRtqx+TFSKrnqtr6DjO7XgvfnUj3Cv6IhYEBZhg
	+ORtUGJaEGhnX3TF9S7ylk1eypqLYVQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111652;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uIPqw4usoppgrM/6S0/lc1eh2eO3PU0/QSuqaDVTyyc=;
	b=uQFhHCMI1iidd3rwreaCmNLb9hiOUhKHHZLE38eHSgh+V7O915AAxBETw/+N60Q+Iseai5
	oEanJGgRMFXLF1AA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=15ou9FaH;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=uQFhHCMI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111652; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uIPqw4usoppgrM/6S0/lc1eh2eO3PU0/QSuqaDVTyyc=;
	b=15ou9FaH6eTXleyJZgAmVVGw1rhLzAmJz7ciR9cg6UgNHjXPXmdDpG0rUfo/52GgNPyck7
	VdT/uDFFWrRNZq6xgCXb1Snl7zKVrqQhRtqx+TFSKrnqtr6DjO7XgvfnUj3Cv6IhYEBZhg
	+ORtUGJaEGhnX3TF9S7ylk1eypqLYVQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111652;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uIPqw4usoppgrM/6S0/lc1eh2eO3PU0/QSuqaDVTyyc=;
	b=uQFhHCMI1iidd3rwreaCmNLb9hiOUhKHHZLE38eHSgh+V7O915AAxBETw/+N60Q+Iseai5
	oEanJGgRMFXLF1AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 18830134E9;
	Tue,  1 Dec 2026 07:54:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HHflNyN9DmtGLwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:54:12 +0000
Date: Tue, 01 Dec 2026 08:54:11 +0100
Message-ID: <877bht1lng.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Vincent Larkin <vincent@vincentlarkin.com>
Cc: linux-sound@vger.kernel.org,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam
In-Reply-To: <20261129025538.1177602-1-vincent@vincentlarkin.com>
References: <20261129025538.1177602-1-vincent@vincentlarkin.com>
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
X-Rspamd-Queue-Id: 614DA1F78A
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Sun, 29 Nov 2026 03:55:38 +0100,
Vincent Larkin wrote:
> 
> The NexiGo HelloCam Lite (USB ID 3443:e972) exposes its microphone as
> a UAC1 capture device, but every captured sample is zero. The stream
> runs at the expected rate and the mixer controls respond, yet the data
> is pure digital silence at every supported sample rate and volume
> setting, with or without video streaming.
> 
> Applying the same flags as the sibling NexiGo N930AF (1bcf:2283) and
> N930W (3443:930d) entries fixes it. Tested on 7.3.4 via the
> quirk_flags module parameter, each case after a physical replug:
> 
>   no flags                                         -> all-zero samples
>   QUIRK_FLAG_GET_SAMPLE_RATE                       -> all-zero samples
>   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16 -> real audio
> 
> The resolution flag is the one that matters here: GET_SAMPLE_RATE
> alone does not help, and unlike the N930W this device never logs
> "cannot get freq". MIC_RES_16 alone was not tested; both flags are
> kept to match the sibling entries. Re-enumerating the device in
> software after changing the flags was not enough; a physical replug
> was needed.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>

Applied now.  Thanks.


Takashi
