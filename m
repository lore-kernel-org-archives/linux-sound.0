Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497326;
	b=hAyjmJhc2/UO9GN/WFSrwt2jX6tkNkOlBr7ot8pHkOqfa0a8dfWSY/UbFDZTcIAkiOTO
	 Q3FOwhvEVPBM3iLdoDRcNS0G2HZmllcVqEcYYgHASvvdrjnPqLZ0TZ5JvFLWZkXouhOpM
	 DC0rVyfpEcx1LkyZpZDDmgAfv16D9iCqVGdB/I+JWRjqwGx5Bkflfb9BRGBuJkJT1zQmm
	 lAn7blY1XZSBMzoSs09NbMY6UeS54xiQgznbkZqcWWMuN1hac8CV5/uMKrIBpHEBukcHj
	 6L/QEzk+aI4jkrqjCic9IxldH05ghmYJ+mGPz2HQZPC6OoF1FTZxxxBrf98qBuP7uHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497326;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 User-Agent:MIME-Version:Content-Type:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=8nDTK2g/ZxK1/XWJZwBQz3TuZzDsfEtvJ5KJaWlycUk=;
	b=4Xy4tp0XKm4UVr5yDzbxo8SCP8inrG+lCViuIX4BjeQ+Bt28zfUBCkNpw+uQSDthlhcE
	 yPk76rhMDNOrBWOXBfk2xYoJlCiODm0GbIdaYwGFuxAziv8ya3xWpSqsBrCpQVH+/7ByE
	 bmDmnGO2UNpTyrmHbjOMc/CBcBqtfh7QRK5cbjz6JvUWCFbN/RlmpeTOTL1NtLW3Onvy8
	 Y0hOV2O4h/rr0RZYnO4xCDQHbn7dryuNU/+r4oZgzCrebgCHxlj8vwrgkN1jraxBgl5Iq
	 i4u/4PkWnuin3e+kANEJGYbqt4AC8muSKeTKOjmzuk+a/s0GaTetDRn4RPsJ0nfrP2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rmVCrxnM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=erppJsdd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rmVCrxnM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=erppJsdd;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B002606A333;
	Thu, 17 Dec 2026 08:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B002606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rmVCrxnM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=erppJsdd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rmVCrxnM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=erppJsdd
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B3D8B22034;
	Thu, 17 Dec 2026 08:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797497323; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=8nDTK2g/ZxK1/XWJZwBQz3TuZzDsfEtvJ5KJaWlycUk=;
	b=rmVCrxnM4gk0/3CSyyouN3LX6CWFJLohiY/1ZAZ/Wf7V38ujFxQMc5fNPndx0PzWMq9p3g
	B3+QrpKx4Jq2aCPV2UjtWldP66/1NCEgJE1a4GsLl7+izE/tevgInQ8P1UWLZPZrWCC2U3
	5B14KyATDAhH9Vx9qxyljuWBwAc7xWo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797497323;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=8nDTK2g/ZxK1/XWJZwBQz3TuZzDsfEtvJ5KJaWlycUk=;
	b=erppJsdd7GEoGp9/bI73zrV1K278ab/I+9Su/bAn6OSNIPkal+5FeFAJPG4O3XVbJWHkwv
	6v7MiqvK56MKUhCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797497323; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=8nDTK2g/ZxK1/XWJZwBQz3TuZzDsfEtvJ5KJaWlycUk=;
	b=rmVCrxnM4gk0/3CSyyouN3LX6CWFJLohiY/1ZAZ/Wf7V38ujFxQMc5fNPndx0PzWMq9p3g
	B3+QrpKx4Jq2aCPV2UjtWldP66/1NCEgJE1a4GsLl7+izE/tevgInQ8P1UWLZPZrWCC2U3
	5B14KyATDAhH9Vx9qxyljuWBwAc7xWo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797497323;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=8nDTK2g/ZxK1/XWJZwBQz3TuZzDsfEtvJ5KJaWlycUk=;
	b=erppJsdd7GEoGp9/bI73zrV1K278ab/I+9Su/bAn6OSNIPkal+5FeFAJPG4O3XVbJWHkwv
	6v7MiqvK56MKUhCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5C02213408;
	Thu, 17 Dec 2026 08:48:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Am03EuuhI2t+MwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 17 Dec 2026 08:48:43 +0000
Date: Thu, 17 Dec 2026 09:48:42 +0100
Message-ID: <87o6akz40l.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Linux Sound Mailing List <linux-sound@vger.kernel.org>, Linux Kernel
 Mailing List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] sound fixes for 7.4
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
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,vger.kernel.org];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

Linus,

please pull sound fixes for v7.4 from:

  git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.4

The topmost commit is 48f4c2276a92de7f89ecd1dd1c6609bd20658ed3

----------------------------------------------------------------

sound fixes for 7.4

Hopefully a final batch for 7.4, just a handful small device-specific
fixes, mostly quirks and fix-ups.

* HD-audio:
- Mute and micmute LED quirks for HP Laptop 15s and EliteBook 6 G2a

* ASoC:
- Fix volume limit calculation for SX controls
- fsl_sai: Enter cache-only mode before disabling clocks
- Intel / SoundWire: RT722 SDCA support on RPL, quirk for HP OMEN 16,
  and CS42L43 headphone volume limit on ASUS Zenbook S14
- AMD: Quirks and DMI overrides for Acer Aspire AG14-21P, Huawei
  BOM-WXX9, and MSI Claw A8

----------------------------------------------------------------

Avishek Sen (1):
      ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15s-gr0xxx

Bard Liao (2):
      ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0 support
      ASoC: Intel: sof_sdw: Add quirk for HP OMEN 16 board 8A4D

Clark Wallace (1):
      ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P

Derek J. Clark (1):
      ASoC: amd: acp-config: Add DMI override for MSI Claw A8 BZ2EM

James Fu (1):
      ALSA: hda/realtek: Add micmute LED quirk for HP EliteBook 6 G2a

Maciej Strozek (2):
      ASoC: ops: Fix volume limit for SX controls
      ASoC: sdw_utils: cs42l43: Limit headphone volume on ASUS UX5406AA

Shengjiu Wang (1):
      ASoC: fsl_sai: Enter cache-only mode before disabling clocks

Valery Teslenko (1):
      ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9

---
 sound/hda/codecs/realtek/alc269.c                 |  5 +++
 sound/soc/amd/acp-config.c                        |  7 ++++
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c     |  6 ++-
 sound/soc/amd/yc/acp6x-mach.c                     |  7 ++++
 sound/soc/fsl/fsl_sai.c                           |  5 ++-
 sound/soc/intel/boards/sof_sdw.c                  | 10 +++++
 sound/soc/intel/common/soc-acpi-intel-rpl-match.c | 45 +++++++++++++++++++++++
 sound/soc/sdw_utils/soc_sdw_cs42l43.c             | 11 ++++++
 sound/soc/soc-ops.c                               |  9 ++++-
 9 files changed, 100 insertions(+), 5 deletions(-)

