Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827752;
	b=ud6Ow3mIIfKQ6XV4h6mCGpYOpu0vk2ZKEEmDM2yFQFXKqShOj+ml4WAz8++D4Kwhetla
	 rXw89Jf4B4OFmveY7pPZlBFA6ISsldYB612qKXfBJQKZr8uWBD8waOFySK+6bvE4N/38E
	 9jAFNBNBfSrpKjNyNg3gL172REsxWiTleK+ukHMymcuK5vAF80PZXaoJARuCKifzLWN1Z
	 VJvjdU+GRiNGsz7MMmnwaw58UjcK8GUgUnGrVWT5ocQ2Dz8gscoNl0AXGF8lFgDXduD2r
	 1RYHqAYZTA2/y2NE+TchxXOTDiPVaYe9T5NlO+nAxRdhQB5mJGct9NCU1LfCiclrODg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827752;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=996sRaIZfXQJdc3rWjsvWMbjJ6bR1ewUNg/utjvI9V0=;
	b=LdmFA3khWhV7tVsm3H0fIDD+aa6o/vR7qDDcsu5+gyjqWYWhHY9JCoRS2sISv+WT2g6X
	 c9ZGZO6iLi6qDALXG4u4CI9CL7adHWDMqBLCQvhUbF80+abiCJ1uUtdIhL8t8DJzlw5s3
	 oChsmyiifUJdhlFDBbhXTNjAjw8Bf/KxgHf87UVhmJqZgTWxw7V3ylvSor7KMK8UMrM27
	 wi5N01W9uoEf4UYgBxVeqmdtxdExw8aNaueV+nk7jvbbMaYhEDtUN7aCnZPJASmIevB+2
	 t1iA5SreFy3uilfSCBEhz2jKUrT6j/OgPPNKzAJg1Pd3VCqaW3ctwDXPGbl+vt+X/hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ORIv77A8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3zIYLFpm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ORIv77A8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3zIYLFpm;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C596606A31D;
	Wed,  9 Dec 2026 14:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C596606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ORIv77A8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3zIYLFpm;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ORIv77A8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3zIYLFpm
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3429C1F766;
	Wed,  9 Dec 2026 14:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796827750; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=996sRaIZfXQJdc3rWjsvWMbjJ6bR1ewUNg/utjvI9V0=;
	b=ORIv77A8x8SiLayWUjrIXN/fA3xwicYVSRpwOE18ecwC/Xn4a5h0+wci4ySLTwN+wR1Duc
	/pdpLXmlbztV7H2duHVHEz4NnWLXN6RSJE9E4/xzPw9JMJXtD8dj1kkX9atzXxbfHIj8aY
	Xe492Zg/kF9RYouK/7TC/E9vSRHLXRM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796827750;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=996sRaIZfXQJdc3rWjsvWMbjJ6bR1ewUNg/utjvI9V0=;
	b=3zIYLFpmVgAWkFSZF6r0ZyYm0V6OCFeIZhKGGnB1DGbEfW+JzXMb7uM+w/QXXeMwSi6e3+
	DPfJKKs6/MvDDrAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ORIv77A8;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=3zIYLFpm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796827750; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=996sRaIZfXQJdc3rWjsvWMbjJ6bR1ewUNg/utjvI9V0=;
	b=ORIv77A8x8SiLayWUjrIXN/fA3xwicYVSRpwOE18ecwC/Xn4a5h0+wci4ySLTwN+wR1Duc
	/pdpLXmlbztV7H2duHVHEz4NnWLXN6RSJE9E4/xzPw9JMJXtD8dj1kkX9atzXxbfHIj8aY
	Xe492Zg/kF9RYouK/7TC/E9vSRHLXRM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796827750;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=996sRaIZfXQJdc3rWjsvWMbjJ6bR1ewUNg/utjvI9V0=;
	b=3zIYLFpmVgAWkFSZF6r0ZyYm0V6OCFeIZhKGGnB1DGbEfW+JzXMb7uM+w/QXXeMwSi6e3+
	DPfJKKs6/MvDDrAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E43DC134AB;
	Wed,  9 Dec 2026 14:49:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id XphdLmVqGWshVgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 14:49:09 +0000
Date: Wed, 09 Dec 2026 15:49:09 +0100
Message-ID: <87pkvaa4re.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Roman Popov <ptrnt@ntdv.me>
Cc: linux-sound@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: Re: [PATCH] ALSA: hda/realtek: Add quirk for HP ProBook 455 G8 mute LED
In-Reply-To: <20261209141402.46797-1-ptrnt@ntdv.me>
References: <20261209141402.46797-1-ptrnt@ntdv.me>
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
	BAYES_HAM(-3.00)[99.99%];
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
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[ntdv.me:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 3429C1F766

On Wed, 09 Dec 2026 15:14:00 +0100,
Roman Popov wrote:
> 
> The F5/F8 mute-LED keycap indicators do not light up on this model
> (SSID 103c:8a91) because it is missing from the
> ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF quirk table, even though sibling
> ProBook/EliteBook models (G6 through G11) already use it.
> 
> Signed-off-by: Roman Popov <ptrnt@ntdv.me>

Applied now.  Thanks.


Takashi
