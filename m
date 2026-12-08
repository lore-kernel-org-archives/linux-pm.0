Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754357;
	b=zblAM7ilWgTmQVaexz4QV1PFBsjtYmLlC7oQy2CNNkf5Z9ItxX1pd/9Bf1hfj4w/bpOB
	 QRXdb1iLcFZrsy+HYEp12qbyNLQnbS3bXzNySGHqsAXz/29FRhOt9S4PvKaSq477TH0OE
	 e8uTQVQv9wEcmcf5IRs9xOgLngEw6yuFQ8BBDN6mL4APGk+5gXZQvbpaeEfu7vVYvkd18
	 ma/uxs389HccoebPA7vNM6wrGmJyRSqnGBMiAx4z1aNMkTIXvXNAIcgk/L/zWTTe9SCpY
	 SMTSvficUiROiQpM5/1M4dFGUa71UdrzSJgWrPXWbwiPmcJII7CHGZHEio9Jaxphacw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754357;
	h=DMARC-Filter:Date:X-Lima-ML-UUID:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3buFv26KLseWjou/2++W+6PgsjKr3hjqB5USAhPWhAs=;
	b=uT0AL0qQ3KhOjnao0YOkUdnV11EWVbel878CmhCtuJlN3akdVQ2M539eL8uAC3XYYjNY
	 eEu0pOomuH63QJNR2RZzOs+oa7TjolJIJ5roCnfHVTtvefZSD3mED6mP3xPPx49hJdJHH
	 ajgLuEGDCcusdsTmHGbZ7xFaLhhZ1KRhPPONyQkHiHkZGeTrCUvZwL501FQffuK/xiN6v
	 avJoTpFROpafhjt+bEkdHVFnz2k94lkxBcC+KDSw4/vK8eDFzBuIxbiwhdOdShFqBWEij
	 ukpqh5R27j5F0C5uHFtyu9mMl7O9H0DPgiZs7IsPF9/nhJTdcxBgDWKf3wQnpaJ/ptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=kD7jkQmS;
	arc=none smtp.remote-ip=91.216.248.212
Received: from bulk0.mail-out.lima-city.de (bulk0.mail-out.lima-city.de [91.216.248.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FD2606A695;
	Tue,  8 Dec 2026 18:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FD2606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=kD7jkQmS
Date: Tue, 8 Dec 2026 19:25:46 +0100
X-Lima-ML-UUID: aa68556d-2ab5-4ba7-9935-3a60fe1cae9a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796754351;
	bh=3buFv26KLseWjou/2++W+6PgsjKr3hjqB5USAhPWhAs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=kD7jkQmSr7uRf+rZneTJ2raca5qEi7PxMZGfZgp4y8adsEq2iWA8aeBRaK2kCq7Sh
	 kvOy/nKp0/dAiP16iiYSdUusPdFKhXOdAB7nfGImIdWEWdZKlaFI9Mx8t5/cvJ8Ngl
	 ja0pkpx8DmUClCBIyVZqHvRpOQmVjiuVgYR9gtYoqUezW8dxsHUuJ0Lf296/r3ttKv
	 y/ly7bzTjp3qk5TUB7G6vn82qrW3YsEXUadtsp5+63Akca0JMfLyu8AK1E5WCf0ESH
	 r1f6dCdYwraGCwbWf9dYd6vBxP34AGt2LkmGSNSojScROXrcYNGFPf8COUrrCBwdHD
	 /019LDhjoESJQ==
From: =?UTF-8?B?QW5kcsOp?= Eikmeyer <dev@deq.rocks>
To: Chris Paulson-Ellis <chris@paulson-ellis.org>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 linux-kernel@vger.kernel.org, rafael@kernel.org, linux-pm@vger.kernel.org,
 lukas@wunner.de, yu.c.chen@intel.com, Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v2] x86/cache: Restore AP cache state while bringing
 CPUs online on resume
Message-ID: <20261208192546.41b29c47@kait2en-mbp15-1>
In-Reply-To: <CAOo6X3_QfggPnw92NaGGm+bOhTpOkzHpLjqSK3wdEN=FvgxJcg@mail.gmail.com>
References: <58e11487-296b-4c95-b2e3-fbe60886a971@intel.com>
	<20261208104208.125856-1-dev@deq.rocks>
	<CAOo6X3_QfggPnw92NaGGm+bOhTpOkzHpLjqSK3wdEN=FvgxJcg@mail.gmail.com>
Organization: KaiT2en
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026 17:45:22 +0000
Chris Paulson-Ellis <chris@paulson-ellis.org> wrote:

> I've tested your patch on my ancient MacBookPro11,4 and it works for
> me too, as you would expect.

Hi Chris,

thanks for testing!

Re changing the MTRRs without disabling the cache. The hotplug path
disables it. cache_ap_online() runs cache_rendezvous_handler().
Which calls cache_cpu_init() on the incoming CPU. That wraps
mtrr_generic_set_state() in cache_disable() and cache_enable():
CR0.CD set, caches flushed, PGE cleared, TLB flushed, MTRRs disabled,
then the reverse. This is the sequence from the SDM, the same the
delayed path uses. Confusing, but this should be it.

And re the mtrr_mutex comment in cache_ap_online(). It names two
callers, "very early time of software resume, when there absolutely
isn't MTRR entry changes" and CPU hotadd. So the resume case is
covered from what I understand. User space ahould be frozen at that
point so i don't see anything that could call mtrr_add() or mtrr_del().

Re d0af9eed5aa9... I read it the same way. The commit message says boot
and resume delay the AP init so that rendezvous at the end covers all
APs, and the single CPU online case already did one rendezvous per
CPU. It doesn't say the delay is needed for correctness.

If you are fine with it, could you give your Tested-by?

Thanks,
Andre
