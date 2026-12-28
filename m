Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470497;
	b=VJiRGc+Jcqsjem3TTN1Bky3ch1CjzRez9OZW5oiDkR6REwQec9Jnw16/iLgKikpyhQrD
	 oELAeHJ6JqfT3PTQeyKJqOtzzUUyeVk9g/bpTIY9JMA/jXl43x1Ft16WnEmbPhNWHVX1l
	 eBDeoBrSyvJwHUM1Zj7ILf9tFiYOSlyjOp3LC7Qios/Gn+1Gni1vVbDjRKu744E+Vtqp3
	 iZHKww6D6RrLjVGyvA2CfwkKpy2jsm8Ey406Q495i59hYpi5i6J+EnJrenHuJaqInHFu2
	 ieH/aGmE3cCzSfGYbBh68DBLR55pBtNQA7asdQnHv9d6nG0TNP2h1spNGQLeTh8Dlpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470497;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 From:Subject:Disposition-Notification-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=zIUK4qHIkduCVsU+pUzlpI2TEZeS4+uw/I/1rXzNVyI=;
	b=aWA1G45W18jHgpDSrUeHJaceyTAu+FOG90xXvx4qTNzWqSxWSvtz7d18jXlWWCf6i11L
	 NSwisTumyA3jY9PWxks17vCOF6wsDyOT9b3QEBotpKd3Y3pwlXeLcrHGov4TMJqwLzdAe
	 ktgsCRh73vrEnS/F6GDI5kffI+wbQPvoEoI0H6/S2s42M+9XGwq9qvODu4ulGEtjmVdeR
	 2u/of2Tix3h5JscyM3EoB7CihQkHX9fj+DkJ4pQC4tImMryZ6RPpkPl/TLnL9dWsFK2iV
	 kL6AbbsN54xlLKnn2TBznlGKVx1VNO06PJ06vmWhbDpXIZhm5KCRr7Slf3JLgmVQM2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=masche.org;
	spf=pass smtp.mailfrom=masche.org;
	dkim=pass header.d=masche.org header.i=ralf@masche.org header.a=rsa-sha256 header.s=s1-ionos header.b="s2LT/U2n";
	arc=none smtp.remote-ip=212.227.17.24
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD28606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 15:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=masche.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=masche.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=masche.org header.i=ralf@masche.org header.a=rsa-sha256 header.s=s1-ionos header.b=s2LT/U2n
DKIM2-Signature:  i=1; m=1; t=1798470487;
 mf=PHJhbGZAbWFzY2hlLm9yZz4=;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=masche.org;
 s=s1-ionos:rsa-sha256:fbE2WWgTPTgY5V9vfG0bqolGNgqO
   hdbIBq1jZDkGW4FARDWKhBrEoAlVFsSsEbsQm1NcCUrpQ36N5IwHU6kD478eCfOV+g9xIfTXUaK
   JRltzpM9ZovNvxLzQNIgVybji5HWWFLQ4E1HX+ZsNrHSUxY48jxXJH51cxiBJCufrdypKDgq1ol
   2xvQdB9mYw7PW6v2jtYCQISGtd+W6PTvkf1EoYEJkTbTClj+cQ6/DDpiteeLFIdR1U975ZGgfPK
   PBy5gkc5jJOyqb1tZznVx3ghk2rMxHR0rHb1G7v+gMaeGrxnBDpk3lRBac5LDhVhL+f3bMH7HDA
   d78ezWrAgYNyvg==;
Message-Instance:  m=1;
 h=sha256:
   o/yUL3pN5RlKekIXBL7+0i24SrCbfPyR7bpO12MvpFw=:
   zIUK4qHIkduCVsU+pUzlpI2TEZeS4+uw/I/1rXzNVyI=,
  sha512:
   p7A37LsSkWw5xeoshufSejNywM8afecMK6YdECf8bLAdb0lGGiFxDKs0DsCWsD8cBKHmb6XrWSnJaA5NorDXFg==:
   1jtLagMI15FqdqD/G0sh47hvfa7KhWt7jt1daIhXODgJ8TEZcUJqs0ZSATtlwfjDzoWadZ2whk8UMQhR5RcXaQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=masche.org;
	s=s1-ionos; t=1798470487; x=1799075287; i=ralf@masche.org;
	bh=zIUK4qHIkduCVsU+pUzlpI2TEZeS4+uw/I/1rXzNVyI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=s2LT/U2njXN2bCA74Iims+NFYh8BGLTF1/7ZQw8iQ4jTHND+e6c9l5+Ws8aszHbV
	 h7tSO1veYxNv82EDBwAN7dXfjIBWmqviYf7MiHYnTn5pmG2IGJwj0VcG9VGsV7/hh
	 dS6sr07tCJgZSRssQcLqZmdWIBsi6dQVgsyAq6aWczuvH7a5tLiXfAuz0aNfDkwZ6
	 khAS+gmJGtC0vfuQ6029x3Y0rYEsBUgX97kI58Hv7VBySrRak/8OofOgWDGIO+0MA
	 0b0fD/v2h/c8A73q/QGpBKw5dslAAgL2xPLFCqiIAnxyLg9FD2QSlPur/p6A6bMts
	 qjWGGTiTBLMENamL5g==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [213.165.67.113]) with ESMTPSA (Nemesis) id 1MzQTm-1yUe993Npo-00xiBA for
 <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 16:08:07 +0100
Message-ID: <157b89eb-b99e-40e2-9061-a22fea9ad9ea@masche.org>
Date: Mon, 28 Dec 2026 16:08:07 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: linux-sound@vger.kernel.org
From: Ralf Masche <ralf@masche.org>
Subject: ALSA: hda/realtek: no sound from internal speakers on Blackview
 AceBook 16 (ALC269VC, SSID 2782:1813)
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:EpMD0IxcnFhpWaguI4If5RDqoCNFnmkzRs8nuteuhgvz290UgfO
 eg0pXe1BwMny7nKPqHfu8gQ4rgppwXKaDwVzZCTiuClxb8/FMAwO2wsvoy6PDoa8SmHW8ci
 gwdscrbtzdfZ7na+1xo1x0FKbJGNuV4u/RmR5r3dM8g6zv0mpZM8qmnA7KR4FEiCnQQrvCQ
 euHltLM/QyWm++79OXw9g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:doO1lE2ZaPw=;O5FaOgtQvFT+RywFChzPfReL/co
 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

Hello,

the internal speakers on my laptop stay silent under Linux. They work=20
under Windows on the same machine.

Hardware:
- Laptop: Blackview AceBook 16 (Shenzhen DOKE)
- CPU: Intel Core 5 210H (Raptor Lake)
- Codec: Realtek ALC269VC
- Vendor Id: 0x10ec0269
- Codec Subsystem Id: 0x27821813
- Revision Id: 0x100203
- Driver: snd_hda_intel

Systems tested:
- Linux Mint Cinnamon (live USB): no sound from the speakers
- Bliss OS 20.2 (Android x86): no sound from speakers or headphones

Observations (codec dump mostly taken under Bliss OS):
- PCM 0 (ALC269VC Analog) is in RUNNING state during playback
- DAC 0x02/0x03 have an active stream, mixers 0x0c/0x0d are unmuted
- Pin 0x1b: default 0x90170110 (fixed internal speaker), output enabled=20
during playback
- Pin 0x14: default 0x40000000 (not connected)
- Pin 0x15: default 0x02214020 (headphone jack)
- GPIO: 2 lines, both disabled by default

Tried without success:
- Enabling output, EAPD and unmute on pin 0x14 with hda-verb
- Trying all data values 0x00-0x03 on the two GPIO lines with hda-verb

The output of alsa-info is attached. I am happy to test patches or run=20
further commands. I am not a developer, so step-by-step instructions=20
would help.

Thank you,
Ralf

