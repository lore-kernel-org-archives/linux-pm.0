Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201609;
	b=aCwJga0CYM2rLE6CMMUuXq+fF6PDxyZjOE4u72bjTJgFElLfGCPExyPOTfvdm9IxqUUx
	 y6HMtzoLd4Y1+JLE9vTAFhNdzyuceq1/V+Sf1xKJoRKNflFpL3kRMSNign4NE0xibEOZ1
	 km0B9PWne40KAvF00yAll/jV9WITNIs2ylKBc8/BiLvmtOYNaBQr1Qf6GPWZ5whz+65oi
	 cT8B6kEggjfz3RmWNuQ4tNnTY3Htc6Ei7ssSrZPVdS1pMxJAqf2XHw+oG1MCUdzNuQwCh
	 DWlDL6ACCH2J+87TFX5PXS3OtX1DgvOrXj6uC4b8QMMiEbgGnW9pEH/5z5B+eMCoNfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201609;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=N0bfk5PpXj+v3tqB7td1x9vsA1M3K4obWJ1q68zw+x4=;
	b=dImFheFyp0/kU2WSomGGdGGckdQ4TL66HtdaVTRyFQvtA9ZmEHXe7nzg6i4o7Jg8VX6d
	 OStkYi64JQCxqKLLm1PVJU2jYjDsPdN2FVwt+xqEKETZxpt1luPdCp20J60IYzpyE3bEW
	 72IPBUqgyy6kULphW28aaQ9aE1JSTQRZ4zAvKAy9C4uzb0ktntbanZ+X+DG239NATZboo
	 FnwTD0qsi7OdNgEECb0kLjABcO/u2Qp4au7qF68qTpIzbQIzb5gckIINLOnKj5OOQcl/q
	 JCQW0uv6C/TeYS3whOYdDTv+rK+eNlXVkdKpCkW4LBribt+6ggmel1bbrnmJ1Josvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bNGYZD3X;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WaADC2kQ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bNGYZD3X;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WaADC2kQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9504F606A333
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 08:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9504F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bNGYZD3X;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WaADC2kQ;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=bNGYZD3X;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WaADC2kQ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 364AA2238B;
	Wed,  2 Dec 2026 08:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796201592;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N0bfk5PpXj+v3tqB7td1x9vsA1M3K4obWJ1q68zw+x4=;
	b=bNGYZD3XEQKCYu7aRpIsxmLAtfd2I8Z+g6iE5ShKH5L3wMRJTEe0eKbDqxwubePXJ9C0NZ
	9lWEsrs+Ubqw1JXqxxi4JYQx/gJjta82BiEN/MNb+Gzf3WUcv3fciHubcIPsieYGWhvvlj
	IdRcM4/VKwmLiH4YCuBgsFwStH1z5Do=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796201592;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N0bfk5PpXj+v3tqB7td1x9vsA1M3K4obWJ1q68zw+x4=;
	b=WaADC2kQSDqmHxQW5b59s22l/UfP1zjfGR0iWfrJrzkITYyTx4+efQqlaam3rQ0kkCYtIk
	gqsOgx3uRdMPuuAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796201592;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N0bfk5PpXj+v3tqB7td1x9vsA1M3K4obWJ1q68zw+x4=;
	b=bNGYZD3XEQKCYu7aRpIsxmLAtfd2I8Z+g6iE5ShKH5L3wMRJTEe0eKbDqxwubePXJ9C0NZ
	9lWEsrs+Ubqw1JXqxxi4JYQx/gJjta82BiEN/MNb+Gzf3WUcv3fciHubcIPsieYGWhvvlj
	IdRcM4/VKwmLiH4YCuBgsFwStH1z5Do=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796201592;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N0bfk5PpXj+v3tqB7td1x9vsA1M3K4obWJ1q68zw+x4=;
	b=WaADC2kQSDqmHxQW5b59s22l/UfP1zjfGR0iWfrJrzkITYyTx4+efQqlaam3rQ0kkCYtIk
	gqsOgx3uRdMPuuAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5AA3813505;
	Wed,  2 Dec 2026 08:53:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id dmymCHfcD2tyBwAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Wed, 02 Dec 2026 08:53:11 +0000
Date: Wed, 2 Dec 2026 09:53:09 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Sreeshankar K <sreeshankar0910@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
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
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v17 1/8] dt-bindings: clock: Add SM7250 global clock
 controller
Message-ID: <20261202085309.GA156511@pevik>
Reply-To: Petr Vorel <pvorel@suse.cz>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
 <20261201-sm7250-v17-1-1477c54422e1@gmail.com>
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
In-Reply-To: <20261201-sm7250-v17-1-1477c54422e1@gmail.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	HAS_REPLYTO(0.30)[pvorel@suse.cz];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[27];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,redhat.com,baylibre.com,gmail.com,intel.com,arm.com,gurudas.dev,linaro.org,vger.kernel.org,oss.qualcomm.com];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[clk,dt];
	REPLYTO_EQ_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[qualcomm.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:replyto]
X-Spam-Score: -11.00

Hi Sreeshankar,

> Add device tree bindings for global clock controller on SM7250 SoC.

> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Petr Vorel <pvorel@suse.cz>
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---
>  .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |  13 +-
>  include/dt-bindings/clock/qcom,gcc-sm7250.h        | 163 +++++++++++++++++++++
>  2 files changed, 172 insertions(+), 4 deletions(-)

> diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> index 098a108b8..ee9cb8759 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> @@ -4,20 +4,25 @@
>  $id: http://devicetree.org/schemas/clock/qcom,gcc-sm6350.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#

> -title: Qualcomm Global Clock & Reset Controller on SM6350
> +title: Qualcomm Global Clock & Reset Controller on SM6350 and SM7250

>  maintainers:
>    - Konrad Dybcio <konradybcio@kernel.org>
> +  - Sreeshankar K <sreeshankar0910@gmail.com>

>  description: |
>    Qualcomm global clock control module provides the clocks, resets and power
> -  domains on SM6350.
> +  domains on SM6350 and SM7250.

> -  See also: include/dt-bindings/clock/qcom,gcc-sm6350.h
> +  See also:
> +    - include/dt-bindings/clock/qcom,gcc-sm6350.h
> +    - include/dt-bindings/clock/qcom,gcc-sm7250.h

Maybe qcom,gcc-sm7250.h would be worth to rename to qcom,sm7250-gcc.h ("gcc" at
the end). Quoting Dmitry [1] replying to my question in the past:

	> I noticed GCC headers file names for SM* SoC have 2 patterns: "qcom,gcc-sm*" and
	> "qcom,sm*-gcc":

	The second form is the preferred one as can be seen by the platforms
	(and time of creation).

[1] https://lore.kernel.org/linux-arm-msm/jioy2avjhyo2g7m6igrr3opikbnpp32heucpamiebqbx3udvlj@itrwcbog2m5w/

>  properties:
>    compatible:
> -    const: qcom,gcc-sm6350
> +    enum:
> +      - qcom,gcc-sm6350
> +      - qcom,gcc-sm7250

>    clocks:
>      items:
> diff --git a/include/dt-bindings/clock/qcom,gcc-sm7250.h b/include/dt-bindings/clock/qcom,gcc-sm7250.h
> new file mode 100644
> index 000000000..ae81f445c
> --- /dev/null
> +++ b/include/dt-bindings/clock/qcom,gcc-sm7250.h
> @@ -0,0 +1,163 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Copyright (c) 2018-2019, The Linux Foundation. All rights reserved.
> + * Copyright (c) 2026, Sreeshankar K <sreeshankar0910@gmail.com>
> + */
> +
> +#ifndef _DT_BINDINGS_CLK_QCOM_GCC_SM7250_H
> +#define _DT_BINDINGS_CLK_QCOM_GCC_SM7250_H
FYI Interestingly enough, all include/dt-bindings/clock/qcom,*-gcc.h files have
pattern _DT_BINDINGS_CLK_QCOM_GCC_SOC_H (e.g.
_DT_BINDINGS_CLK_QCOM_GCC_SM8650_H).

...

Kind regards,
Petr
