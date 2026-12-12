Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085308;
	b=J03N8lHJv9rQ67y1yckq3WF7gmSRD24yry1+c7eo8Mn07oRPskucC8sawWIZi3TfpvXB
	 LQYvK/v/1e3DFKWxpu1QPkX0F8CLqgJu1DB+B2TsQ9opAdBt6AjgK3MybbC9qc0W8ctbN
	 Coc1D+DxVvoG/b4+KgvuICHPayVQ6SqcTCanYIirzJH3FAXwxGodZTljSQGWyf49ZF6QC
	 xmADZhVF/Ciy2iDMonz69hkkBzzS9QTU6wHqW1Q9bJ3z9DIYi1IAxqAx2/XuGyHTg9Le8
	 KctpNQ9jVePuGEq+Al4m6wxhFDc99qQVBOL/ARZcVhubSJaS5WQIaHm+7SLIE+GEj4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085308;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=z7A6xWzBqGoRbPxmZfGSzpbEvLFNVOfpiyM1aQvDe58=;
	b=DZoWzcPCMir1jO9Q3TcimKQsfklMsq48oFVKvgphjiVzgkMbJT46S5HpvlM6nmP27vV5
	 xhaflNS8A7dJrU4aN1CVGSDw3W0bRCcXzDxP4aLeoX28RN+YGMJB3Pww81PTTjM/r2hE5
	 +3WOjWIRXztlSkEpUq9nItn9ACdY6JHSiaUTjq2P0JWutuVfeOoZdZpv+QC7dUwWkgc9M
	 j++mb1+09eygSC5tyJu40LScR6hvaSiHsUnXrBtdPFlXB62yAO7QN4bEiScY3v00xHnNa
	 QPaAQRS8/uNEBE0uxmwW9adoZ+6DQvupzRv0YEns/2dq/c2OURmQ8EcPuoVQ9bXy9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CdJvA4ph;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+d01dRgP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=fuGtVMn3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=96sfNGDA;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AB6606A31A;
	Sat, 12 Dec 2026 14:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CdJvA4ph;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+d01dRgP;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=fuGtVMn3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=96sfNGDA
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id EC1AF1F832;
	Sat, 12 Dec 2026 14:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085306; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z7A6xWzBqGoRbPxmZfGSzpbEvLFNVOfpiyM1aQvDe58=;
	b=CdJvA4phRcGvCI37ONsDmIdPwkEpAowA1sAEYBA6xrd2c42vZyBZ1vrcMRlsN4NSHt4CZ+
	zLK5xk1P/5kgazFX4tghAUIHzIGo/noipfuxjSkmLmsLY09E9fFfFmDyqgPODsWpsCxWs8
	Y00imZUJcMPCVOK1RA95WIkaYKkdBuo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085306;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z7A6xWzBqGoRbPxmZfGSzpbEvLFNVOfpiyM1aQvDe58=;
	b=+d01dRgP6paTR8q1p9Is1v3JltCTRS2fRFuUKvdZxVFMZ04GGX9gUJvWyykbzSa+LAExYT
	Cbt3GfurQZDR0mAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=fuGtVMn3;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=96sfNGDA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085305; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z7A6xWzBqGoRbPxmZfGSzpbEvLFNVOfpiyM1aQvDe58=;
	b=fuGtVMn3BUuWW9iS6Y/0MqxJ9Nb/2AMBI3WdhUqZH9kW6Y3AyqHZQXTKli87b0Lc59Sx/b
	H/A5fDhO23vSrcIJAv9hTC5003tP+5vXC62RbDRYqoMPc2RWlf+2/rhqdbndlDT2xD5CEa
	QCBqjwZvgqeaQWRSHtaU+pccpQr2Cy0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085305;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z7A6xWzBqGoRbPxmZfGSzpbEvLFNVOfpiyM1aQvDe58=;
	b=96sfNGDAL0dvpvFqksfDR7Qc53QcT3xvSEhrUbA2EEXrFsokNS2/TABtg8hC36bgDawiMI
	Xek/DMZzMRkQ/aDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 79E19134B1;
	Sat, 12 Dec 2026 14:21:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gFDnE3lYHWtzSgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 14:21:45 +0000
Date: Sat, 12 Dec 2026 15:21:45 +0100
Message-ID: <87cxr6wpdy.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>,
	zhanjun@uniontech.com,
	kernel@uniontech.com
Subject: Re: [PATCH RFC v3 0/4] ALSA: usb-audio: allow user-defined mixer volume ranges
In-Reply-To: <20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev>
References: <20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev>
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
X-Rspamd-Queue-Id: EC1AF1F832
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
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[linux.dev:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -12.51

On Fri, 11 Dec 2026 04:52:41 +0100,
Cryolitia PukNgae wrote:
> 
> Some USB audio devices mute the output over part of their reported
> volume range, as discussed for the ECHO-A quirk [1]. This series lets
> users determine a usable minimum without rebuilding the driver and
> provides a table for incorporating the resulting quirks.
> 
> Following the v2 feedback, the device-specific range table and the
> remaining special range quirks are kept in quirk/mixers/range.c. The
> generic matching and range application stay in mixer.c. The table
> can set min, max and res, and retains existing name-based matches
> using glob patterns. The ECHO-A entry demonstrates an interface/unit
> match for a quirk reported through the module parameter.
> 
> The read-only mixer_range module parameter accepts a comma-separated
> list of VID:PID:IFACE:UNIT:min=VALUE entries. For example:
> 
>     snd_usb_audio.mixer_range=3302:12c5:0:16:min=-14464
> 
> The rules are applied after the special quirks and static table.
> Only minimum overrides for ordinary Feature Unit volume controls
> with standard dB reporting and a range available at probe are
> supported. Device-specific dB/TLV and minimum-mute quirks remain
> untouched. The usbmixer proc file also reports the resolution.
> 
> The ESS Technology Asus USB DAC (0495:3042) still uses a fixed minimum
> of -90, based on the original report in commit 4020d1ccbe55.
> 
> The series builds with the Arch Linux kernel configuration. The v2
> parameter was tested on an ECHO-A; the v3 offline regression tests
> also cover the dB bounds reported by Sashiko.
> 
> Codex (GPT-6.2) assisted with the implementation, documentation,
> commit messages, test harness and revisions based on review feedback.
> 
> [1] https://lore.kernel.org/all/20261208-sound-v1-1-07249d6ccc40@linux.dev/
> 
> Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

The code changes looks mostly OK, and I guess we can go for
upstreaming.  Could you submit v4 without RFC after addressing an
issue suggested by Sashiko?  If it's done quickly, we can take for
7.5, too.


thanks,

Takashi
