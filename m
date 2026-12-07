Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652912;
	b=hkdByg9D/vWkNMU10HB8Vejye4eo3qLg2WMCpW2x+71W9tyCUajFeebx7CzxsN8gNpeE
	 6ow7ayEguVc7z10CO87gWvOk5QR5yEf1gqiU5wfe3DJ227T00kCcYCnzWADKZwZBMestl
	 hEP75GWr2xCD+PPzXNMpSd1G5ONq9m3U1KXzKbVp9VZmyaJnIqujO++xvGTf9AKKt2Fxi
	 EXprR4FatPS2xGsNfT3bBixfWbwuTEiE/AS/aYZLHhhYvjrLllP+gkcnuxkmoakAsKzp1
	 xQFakEEudOTUorCDQz66lOXRE0zIXoH2dhONj7E53ii105pLL5/LwIx2q7E4j3fLkBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652912;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=tcXHMwN+vnHKYn190gLg6pCTPcNlrXiw3eZAjWXPJLE=;
	b=CWH6XmB5nTWjgy6CL4UY3yb2dCvTna/K0ByI0UNV6ySNckn2akyP4ZQy8d3CXMBVOxB2
	 XrzONrMOl1xUibjzSog3Vf5gS749J2Bdi3zmF6zdVD6HdjssKDBJ//eYORafzU2mRoBql
	 cLdWmhMlQNOqYyaIpT3VnZaFBpd+lGZ/trZ5DHYLd1WUE/BU5kok5rFt+c+CZcRE3S8Bx
	 v77ZX6uapbdn8aMp7coHfquqmJq7l86JxfU/YTbICPuzajGFcVFcdOLXbYDIkHr0BmXuZ
	 TFp/7UmzA/gbpHyRAigg3C5Blc0CLS8oGOtNMWovQcEpMGAuH8NpdWHP09hcb6rtvjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4arQRf9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513A0606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 14:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4arQRf9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812CD1F00936;
	Mon,  7 Dec 2026 14:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652912;
	bh=tcXHMwN+vnHKYn190gLg6pCTPcNlrXiw3eZAjWXPJLE=;
	h=Date:From:To:Cc:Subject;
	b=a4arQRf9X0B/hjoSJGhtP1xKICWTU03BSX8U6gOV6i6SFE9998m2hkItKOud7geR+
	 isYbJzJ0K/Jiyf2Raaii6V7wiYDy9NNpEPccpkJlQd2/Ouj7Pxv8F5xatZzCOSZ/N4
	 acJWejMRZCSrSVMLJpeTJ4gdW3FMsPhxxxmzQ/Y8pfa+R/vu8jwEVBCvGPYaimDZdW
	 wLzQfvTrTsC3+brvUu8eOziWgchUdDOxrRVJtCqrTJT954nDSSTjWvkiqqF+zouxqb
	 FE8Fb1J21OlByMXxTxS0PevhbcmAIW0s1l1jHolt2v1iXOexL2/hnBrmbBtUMDOawf
	 S7vgAZZwgss8A==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id CF44E198003A;
	Mon,  7 Dec 2026 09:15:09 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 07 Dec 2026 09:15:09 -0500
X-ME-Sender: <xms:bL8Wa70GrAbNs93vyuhrJiqwUu_Bv6qBEuXcZsmSI8ddtEvvdDSHLA>
    <xme:bL8Wa06AF10gaq8y50B0MSYCyU_0QRadB2H1KjyL97tW5FtifMsTPAapSy9KXN2tV
    3UAaYEF2S33UOOiSKkgKk_MPEIH7p4M0awxkNLuGgubhtcSLTo2n8YwUg>
X-ME-Proxy-Cause: dmFkZTEsyy2YUJaVlWyc+sdQooeN98ghEFM2V7Y8+Dmdbq4vJfZXyWp2Mjdvig8kUj1LL3
    PcRi+VGVWCmWEqDlruP8oD3VtvFz21UiQ+Gffmq7kYzD3ShVsUZ3s70Pm6/J5AatvC00Po
    +wDLiIL2FOTTqaP/txhOH9xQvB8Du7fU/Nv2Qbj55La3/Uv2uKGJJERSdUXFJdvNKlInUh
    3vsmD78Ivs4asrLGJWWe75s/zK0Ac7JBgved5Rhw1FnppU9+vUwhFyqVdlCRIpwumGDFii
    Qtz2vMeJOWFdoO3DNix+PBrWcnAUHxdG7ufubU9Y+6xlXm+SUcidzTenWgsF/0XqFsX1oB
    vWO2k1ym72QBx3lVdRL4eC4ZnwRMqVsFOTw7OoZ82ZvmTBo10HtLDDVgzHLfG+SA1oQySt
    RMqWWV5mIWJe0K5eFEHd4aRcr0BZKzQiJhf2rqGHqpNxK+pHqS3auajuEc/1n/wh3+cH2R
    DEqU2QCHgU45mZY2vA5JN+LVwO8fwCDAYGCSFQw5ELWtVaeH/R+W5v3g5LVoxUCaM/SmKs
    1oYlkO8sVRXEyow5mP00D6dtrzCLj4ZMsFemXP4Jg9m9a9SEY/OFIRpb3GxzlcQHt+iXXH
    vyqlbKQBBL9kzKxO2F45jeWQZ2WEz+TBw16CTSmSJA+9Jx+QdK0jz2UL1rFw
X-ME-Proxy: <xmx:bb8Wa2wlbcdJRfHWn3IvvOnJ2MaZG5BJx7aA6Gsu4mpWgXrAMkt9rg>
    <xmx:bb8Wa6B6cgkep6oi6FPKf_fLrjQc70cf1-bGLwnBcHn2A4mrPe5Dpw>
    <xmx:bb8Wa7ZxyxXULbaVqUlWn_oiuja2wRjwuX2meCVhWrY3VoGibEglHA>
    <xmx:bb8Wa6hvIsKCLmbA3o3QzyXUFbZoB9hVg0VzcJ5uQ2KxQ946jhQrjA>
    <xmx:bb8Wa16EraXwAilgzPM9VRa0sNjb3tfb1xRrOp4x_EBu0v-MyKYPRLEq>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5BCE72F8005B; Mon,  7 Dec 2026 09:15:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 15:14:43 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Takashi Iwai" <tiwai@suse.de>, "Jaroslav Kysela" <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Message-Id: <99dc8fc1-8912-4d6e-9e74-0b9276055da9@app.fastmail.com>
Subject: ALSA: pcm: should post_reset call .ack?
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Takashi and Jaroslav,

While working on an indirect-PCM driver (the RAD1 v3 patch,
https://lore.kernel.org/r/20261207120642.13104-1-kaloz@kernel.org)
I noticed that snd_pcm_post_reset() sets appl_ptr = hw_ptr directly,
whereas every other writer of appl_ptr goes through
pcm_lib_apply_appl_ptr() and so calls ops->ack.

For a driver that keeps its own copy of appl_ptr this leaves a hole.
The driver resyncs from its RESET ioctl, the core drops the stream
lock, and then post_reset moves appl_ptr. A SYNC_PTR or a period
interrupt in between runs .ack against the old appl_ptr, so frames the
reset was meant to drop can play once, or frames written afterwards are
skipped. SNDRV_PCM_INFO_SYNC_APPLPTR drivers get there easily,
since alsa-lib then uses SYNC_PTR for every update.

The change I have in mind is one call: invoke ops->ack at the end of
snd_pcm_post_reset(), under the stream lock it already takes. I looked
through the in-tree .ack users and found none that mind being called
with appl_ptr == hw_ptr. The indirect helpers do return -EPIPE for a
backwards appl_ptr, so the return value would have to be ignored there.
snd_pcm_post_prepare() has the same shape.

I also saw Joonho Lee's virtio series adding an ops->reset hook that
runs under the stream lock, which closes the same window from the
driver side. If that is the direction you prefer, I will drop this.
Otherwise I can send the patch.


Thanks,
Imre
