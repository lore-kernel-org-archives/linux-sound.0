Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389459;
	b=uLIDoLffNVkD2L8KKgUbgLmf2kn4NXFCZniX5k6Sj1SfONFr9raES0b0ttGFf4ILwUsy
	 dXWqwSvHV7b498rpBxHxkgAVK3wvNMHhERPXJME4RGMR/+GMQ/pau7N1baf6JBXftgUnS
	 bA0ITOiNDGDxXzjHMCiSpGU886UbHNO5KFLFwHnqIDpWroy+HD2iiCqq5CjB6Q3HVYHF3
	 /ifrCUYxHH/7sOaBPUTMqBLes/KelLboszUUApwyRYXiSeAJCFJKBlp5e6KbKivECgbHt
	 lsccadqj5suOVqDCm4qwEaO12GiG4wVVF1T1gijDHLuUD+qoJuoGGpzNpQVKpQmiMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 User-Agent:MIME-Version:Content-Type:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=tMx/aPGOpbHXcwyhfA1XbY4mu6YtkjJzs60sGI8sbdc=;
	b=HwgRT2Y6N4rjc4YIBXmkQ/NrFczpH9Wm5S2hWXALWwwbtVA4yCXZ1AtiRJ0WXngvsyGF
	 QI5FFKHrKu0bTYXMrTix+tCnUrpWePP0w3riV88JcfQHaBE7qNTqCqPhGqSYDuKZIBbhl
	 MQ6Quj/6831svOqIldXl8nlmO/U1QrjiFB4lNtxRiERESvTDXRS6Qt2S73tKyDlVG8pOg
	 w8LwA9JFoncEXKFiioOcWOjawwnRzgBaY4AlxHE4vyTMlopCjygPsW2zczX1qGFS4oi5n
	 nzj9l8+iRIrM6oTmogRQtzBFUJHLf3evbbc0+CY0NsG9y9Tx8ugvYFjemf7D84vNuxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D5sNAP6f;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TXofCWeb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=u9KTWRic;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iwN4XfIg;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C45606A32D;
	Fri,  4 Dec 2026 13:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C45606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D5sNAP6f;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TXofCWeb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=u9KTWRic;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iwN4XfIg
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E80A0381B6;
	Fri,  4 Dec 2026 13:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796389457; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=tMx/aPGOpbHXcwyhfA1XbY4mu6YtkjJzs60sGI8sbdc=;
	b=D5sNAP6fOGd6wxDXtImm6+zXUiAIX7Dp26sOeNmiPUXg2ldwM/OWLHM9S0EDyqmpVCkGG1
	cHQhnZ2k/+Z1VoRTksmiFJDWr1IbOB8z4n8zL1dU7qB8f9yIX2lMgEE+voS+POcWZsrzTd
	uUyrp5tCCbebeK3eNYnLqCqQoNWcBCg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796389457;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=tMx/aPGOpbHXcwyhfA1XbY4mu6YtkjJzs60sGI8sbdc=;
	b=TXofCWebFMqeMPHoeFMSHAtuRftjQaNc3dvP28EN0MBcbCjHpnnpzoFxAhOgZSe77BcCWP
	FxTel8q75xjXX5Bw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=u9KTWRic;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=iwN4XfIg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796389454; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=tMx/aPGOpbHXcwyhfA1XbY4mu6YtkjJzs60sGI8sbdc=;
	b=u9KTWRic+jobqFHgTiybGSiqOgDXtwXRKR26LXwiGcVo3n9OZwFYMDc+sjznQa9MdMF/AE
	+iIYb8qMMWEMx5Gb6sMsFIWnp5Al8cEuUy1/mqal9K2CwFx1YOehFHwS91YN7ntvYFRB1u
	znRSlXMBV4EosK7LRWic6xFzofaZagQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796389454;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=tMx/aPGOpbHXcwyhfA1XbY4mu6YtkjJzs60sGI8sbdc=;
	b=iwN4XfIglHS/ONmXnKJJ9MZ9Q5LdOU5H9LYiTG4NlTh9/FQvTA6VLPWobWWA1XQyZLJ9fz
	C+/YFoVcbOo32BCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7A0241342D;
	Fri,  4 Dec 2026 13:04:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Hbl/E066EmsacAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 13:04:14 +0000
Date: Fri, 04 Dec 2026 14:04:14 +0100
Message-ID: <877bhptcxd.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Linux Sound Mailing List <linux-sound@vger.kernel.org>, Linux Kernel
 Mailing List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] sound fixes for 7.4-rc6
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
X-Rspamd-Queue-Id: E80A0381B6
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
	TO_DN_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,vger.kernel.org];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

Linus,

please pull sound fixes for v7.4-rc6 from:

  git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.4-rc6

The topmost commit is 4ce2a02a314739cafb6c44433324c13f92060a7d

----------------------------------------------------------------

sound fixes for 7.4-rc6

A batch of small fixes across the sound subsystem.
There are a few ALSA core fixes wrt OSS emulation, which have been
added quickly as PoC was presented.  Other than that, mostly
device-specific small fixes and quirks as usual.

Here are the highlights:

* ALSA core:
- Various fixes for PCM buffer management and mmap via OSS API
- Prohibit PCM stream linking with OSS substreams
- Fix audio timestamp calculation for the DEFAULT timestamp type

* HD-audio:
- Various quirks for Lenovo, MacBook, HP, Acer, and Pavilion
  devices

* USB-audio:
- Fix missing 64-bit conversions for 64-channel mixer controls
- Fix probe regression on UA-1000
- Fix router source numbering on Scarlett 8i6 1st Gen
- Further fix for us144mkii driver about URB handling
- Avoid leaking uninitialized heap memory in FCP ioctl
- Quirks and fixes for NexiGo HelloCam Lite and WebCamera

* ASoC:
- Move Arduino Monza configuration out of generic QCS8275 sound card
- Fix PLL reprogramming on stream restart in NAU8822 codec
- AMD ACP6x DMIC quirks for Acer Nitro and MSI Crosshair laptops

* Misc:
- Synchronize system timer shutdown in ctxfi driver

----------------------------------------------------------------

Alexander Selishchev (1):
      ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 14-dv0xxx

Arina Kharlamova (1):
      ALSA: us144mkii: Do not submit a MIDI URB when there is no data

Carl Egbert (1):
      ALSA: hda/realtek: Fix mute LED regression on ThinkPad T440/T450 family

Felipe Pesce (1):
      ALSA: hda/cirrus: Control SPDIF out pin on MacBookPro 11,1

Gianfranco Mariotti (2):
      ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
      ASoC: qcom: sc8280xp: move Arduino Monza config out of qcs8275_priv_data

Hanxiang Xu (1):
      ALSA: ctxfi: wait for a running system-timer callback in the free path

Hao Ge (1):
      ALSA: pcm: derive the audio timestamp for the DEFAULT type

Juan Raul Rodriguez Gil (1):
      ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Masanori Suto (1):
      ALSA: ua101: clamp playback packet sizes instead of rejecting UA-1000

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Munique Feitoza (1):
      ALSA: usb-audio: Fix Mic Capture Volume resolution for WebCamera 32e6:9221

Nguyen Thanh Nhat (1):
      ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Philip van der Matten (1):
      ALSA: hda/realtek: Add mute LED quirk for HP OmniBook 5 16-ag1xxx

Takashi Iwai (5):
      ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement
      ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
      ALSA: pcm: Reject hw_params with buffer size changes while mmapped
      ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
      ALSA: pcm: Prohibit linking from/to OSS substream

Vincent Larkin (1):
      ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam

Walter Weber (1):
      ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering

Zhang Heng (2):
      ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th
      ASoC: amd: yc: Add DMI quirk for Acer Nitro AN515-46

Ziheng Wei (1):
      ALSA: FCP: avoid leaking uninitialized heap memory in fcp_ioctl_cmd()

---
 .../devicetree/bindings/sound/qcom,sm8250.yaml     |  3 ++
 sound/core/oss/pcm_oss.c                           |  4 +++
 sound/core/pcm_lib.c                               |  2 ++
 sound/core/pcm_memory.c                            |  5 ++++
 sound/core/pcm_native.c                            | 18 ++++++++++--
 sound/hda/codecs/cirrus/cs420x.c                   |  1 +
 sound/hda/codecs/realtek/alc269.c                  | 33 ++++++++-------------
 sound/pci/ctxfi/cttimer.c                          |  8 ++++-
 sound/soc/amd/yc/acp6x-mach.c                      | 14 +++++++++
 sound/soc/codecs/nau8822.c                         |  2 ++
 sound/soc/qcom/sc8280xp.c                          | 34 ++++++++++++++++++----
 sound/usb/fcp.c                                    |  7 +++--
 sound/usb/misc/ua101.c                             | 30 +++++++++++++++----
 sound/usb/mixer.c                                  | 32 ++++++++++----------
 sound/usb/mixer.h                                  |  4 +--
 sound/usb/mixer_scarlett.c                         | 16 ++++++----
 sound/usb/quirks.c                                 |  4 +++
 sound/usb/usx2y/us144mkii_midi.c                   |  2 +-
 18 files changed, 157 insertions(+), 62 deletions(-)

