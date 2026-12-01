Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136883;
	b=JM6Hmqpn0M0TYdCvwKcA4Ypl+KWJ8UzGkQOLdoF6TcBy9vGZWmv4jCDpjedZmJajf5s/
	 qPkhYqHM1bg/mfK3mM3GBn4Y+EIO2/qtNDKT1gj+WWjP2p5ALI8PTlEi2rqTOF1hUktI4
	 /ZbcC3flEaXEIFVKY27pd0Ce9ASlkvf0ihs56kxqxL290Vc4PUj6vPGg3yiEVWHMy7fn6
	 zwHgCKskbIrwuq44yYwwRoyRwxCO0Dam+XVfhLoeGCIqqzBIkDeSuCovh8FfioAbb3IWJ
	 Kk9+2JZx2sj+feBb87Zs8iOOGMj+ZAeHLwPKrwUBNdBm65tgvEnf5PWx1bivTOZBO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136883;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=OblqioUu3zqXABWH8XbV1iTbH8FKU9/rr0oA7MW/Gz8=;
	b=jKxzqG+EgTdIxQdomfIT3Kfq0pSFVm/odk68fPtWAeTSENZd8PMkffJVyK/MniXKTbTz
	 qgVuLSNGK/zNSQ0Vsu3ZaaHMEhRstt9tYmoBfYAe/yOgMWfqHt2muLzpTpZdyvJD7u831
	 HjZzBTHdf9xua+Qa442MWHUo9ZjbaIXv8EZi1XeldIT3bWQ2js/NW0bv2uVJGtXoZgElN
	 n+ppCAqG0Aclo3LW/FKc6m+KS+TtcjG8UQAScdC7CX5vX7Cp5qsRgVuCkeHn2q6Oz4w73
	 aP9LB+L6a5vRv3fDVJ0c6Uh5nQusP/iMnJPYUfqrzuRd7q3kI5g21099/k7/+0a5bsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iBVhuvHw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=g3q2nqU7;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iBVhuvHw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=g3q2nqU7;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E62F606A31A;
	Tue,  1 Dec 2026 14:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E62F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iBVhuvHw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=g3q2nqU7;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iBVhuvHw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=g3q2nqU7
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 275A81F449;
	Tue,  1 Dec 2026 14:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796136880;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OblqioUu3zqXABWH8XbV1iTbH8FKU9/rr0oA7MW/Gz8=;
	b=iBVhuvHw4sH7KBqFVliYLdFRbvC+i9pVZnNL6r1bemFiQgnWyoQhSGhDyVZbUx4T+QpIYU
	EWBz8Tu9DKfpZR19T3TWyZr0nsNUZL0qjkzKS/EzRl+JyFUM0MBuL0q0PJIXh10VM6cwT4
	7mfMYJAE+t8rBdqSYeylWcZTapU0CNs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796136880;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OblqioUu3zqXABWH8XbV1iTbH8FKU9/rr0oA7MW/Gz8=;
	b=g3q2nqU7jE0Qi4B7WXQWSLN6rCz8eEr6uZ4e2Da2TDzA6R144j/drwJcYVl6eoIDmkIIvx
	1I0x6rPpYvlNs9AQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=iBVhuvHw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=g3q2nqU7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796136880;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OblqioUu3zqXABWH8XbV1iTbH8FKU9/rr0oA7MW/Gz8=;
	b=iBVhuvHw4sH7KBqFVliYLdFRbvC+i9pVZnNL6r1bemFiQgnWyoQhSGhDyVZbUx4T+QpIYU
	EWBz8Tu9DKfpZR19T3TWyZr0nsNUZL0qjkzKS/EzRl+JyFUM0MBuL0q0PJIXh10VM6cwT4
	7mfMYJAE+t8rBdqSYeylWcZTapU0CNs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796136880;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OblqioUu3zqXABWH8XbV1iTbH8FKU9/rr0oA7MW/Gz8=;
	b=g3q2nqU7jE0Qi4B7WXQWSLN6rCz8eEr6uZ4e2Da2TDzA6R144j/drwJcYVl6eoIDmkIIvx
	1I0x6rPpYvlNs9AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2DC1D134E9;
	Tue,  1 Dec 2026 14:54:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id uIIrAq3fDmuxbAAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Tue, 01 Dec 2026 14:54:37 +0000
Date: Tue, 1 Dec 2026 15:54:26 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sreeshankar K <sreeshankar0910@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v17 0/8] Add initial support for Qualcomm SM7250 SoC
Message-ID: <20261201145426.GC70456@pevik>
Reply-To: Petr Vorel <pvorel@suse.cz>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
 <20d3cba5-74b2-44d1-8465-eacac6096394@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20d3cba5-74b2-44d1-8465-eacac6096394@oss.qualcomm.com>
X-Rspamd-Queue-Id: 275A81F449
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-11.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	HAS_REPLYTO(0.30)[pvorel@suse.cz];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[27];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,kernel.org,redhat.com,baylibre.com,intel.com,arm.com,gurudas.dev,linaro.org,vger.kernel.org,oss.qualcomm.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	TAGGED_RCPT(0.00)[clk,dt];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -11.21

> On 12/1/26 2:51 PM, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm SM7250
> > SoC (internally codenamed Lito).

> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.

> > This patchset is organized as follows:
> >> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
> > RPMh clocks/power domains, GCC and cpufreq hardware).
> >> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
> >> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
> > interrupt controllers, clock providers, power domains, and reserved memory.

> Please slow down with the new revisions

> > base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d

I also wonder what is the branch/tag on which should be new contributions based on.
I'd expect either newest linux-next tag or HEAD of the qcom's for-next branch.
But 19cc08c1a6a65 is based on current Linus' master.

Kind regards,
Petr

> Konrad
