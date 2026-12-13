Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184756;
	b=FlaDwPlhz3jM1rnnJiAhuVXGf6jFqq8lu5rfPmxE/Az0Nc4AOMXstcNv12z362W4F5ED
	 /f8UvoTBNYMjVkZar3x4Bdvl7Ly/jgOT0N+7KsQHAtYXwmpknvai6GqkdlasUTtiktPPv
	 Oh82Dv8I9EUS3ONSnshmYlrBdbIfmS/dNa9pKzB928XeLl+IzZwpmMGvAyVo91YfOGdN6
	 wANhQH8u6xRhSNW/CXAf9tzsim3dED9sNX93rmCMkfp+XYLPJs+p6IJuSCTl0r787VOdd
	 MTo6KPA/n84b75Y8t2gKrzPPpp9zdJU/MQHU5YNQTqIGBiMJ5jDCDCDpbPRg6mxp1jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184756;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=t4V3RohpVo9pTL9GnE8GpvSXg6xG9wwTIEw6oibc9410ZpWR6ccrFACvivtSj6Au0Izx
	 T0F7uJa7g4CbgzuS2AdKWoCR87lgEyCxZShl7iGfGZXmx2kRA0dAII/II4rIRpFjsrttw
	 U89QQko3+9xNY3w0JCnWloVuJxlXC+UckG8XEg42DqLQkG9YURq2Eer0U+9fcOVZYJAC3
	 wtPY0VzcEmhmi2vBSwNQKpvLFSn6D9GJYu5O1Pq9sltYY6DYM4O/nJAGvi0GJEBIKRQpZ
	 naHcyT26255wQoX2xRA0FmyfkGuwnB+QwfP+2sm0k/0YnalNo8XWkICPJ3E3px4sgBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfU4hiA5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sRxVRCCp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42084606A32C
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 17:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42084606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfU4hiA5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sRxVRCCp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=IfU4hiA5MEwk4ZDlUTS738bGrbJt0p5OxdMDLw9l4/sLzJT5g4tn45aT9C41ann7P7pcVi
	+yxOtdq9nr8788g3y5YaG04JADMfz6eFqYPAHhJQPROU22aoIWntbP94iSrJSKGdvRgFC8
	VTj673oYMeZQe3tBEHJh/gABJ9x0dRQ=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-216-w2XsLeLhOEyuAMGbk2Iwkg-1; Sun, 13 Dec 2026 17:59:13 +0000
X-MC-Unique: w2XsLeLhOEyuAMGbk2Iwkg-1
X-Mimecast-MFC-AGG-ID: w2XsLeLhOEyuAMGbk2Iwkg_1797184752
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4cb2e59c263so1446525f8f.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 09:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184752; x=1797789552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
        b=sRxVRCCpyI+a+WKTIuYi8wpYBCqbHNxixbu84JvOAFriV0JgQITG1zgHFg3h5/VHKX
         TgNHsNn5ZwO8xRahV1I6SQcCYT8VRHYhy7eeiUFUVQD+LPvTehykkun1qp317zDEhUpW
         BLskWebQMtYuAOXgdpdTVVqm4irw3/eD92VA09tGHq1Z5GiH4oTYmjGKeJf3Ua+oBX1u
         7lg1Q39aBPxQFuddXVH5uSqEe98iGoOM0enzkb2e7b6nCOjxfHVuXI5FuRcP/Ax4OXz1
         FdNpeFrOmCsJ4z2Uqa/bsEpXKDMZ23bsjg/IFaoI5D9yD1k9h0g2O7sd8rL0C3a99qy5
         ww8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184752; x=1797789552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
        b=RJ1aeXTqqnIy6UEeSFxMHlEtwekijsxR19eHEvn7ZAbQS++HFabmjeiAp0J6AUHD0N
         WKpOnG1JnkkQIGWPVc2RT3oNBMMRIRLL9uQDVQy+Q4Z+q9ixjXR3y6kqVTORUy+kOw98
         8tGLqU8llOlXFubK/0/jBBmGvYzEaVsa7ioO3RW6M6aptRf+b0SMBLDc/I2j1MqDIuir
         BcH6Fn5IiN/LK14cucDLuwj5H5q07J3pDy94I9WEOl4mpG3RBqZK6ontmsE1U5e5z6wp
         JxXcymPvrqRW63oF32Z8DyyRYi1Il/s1bHNM/1GT4JJj4poQdHJJiqHcZ93V8eTxGGap
         Z7Vw==
X-Forwarded-Encrypted: i=1; AL+hErETusLXUkEAW6t/Y2NrTSI+3DerMVRfXMKGCmHf2CTGMbZbZ+t9H8u0I9Q63y5+3lZKgf3ZEIHwXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/G/3nsC5h8myGF2d2f2vdZXG0tcgKLh1d9n66H2M2hyPlf0oM
	Rhzocx4B+MqcROLCqPaYCSN6RWvhMrZ5n9bQKwL0C5GSPF/DsghEa8m8uFXUAamPgYoGe6492G5
	4Clpy1YzIUZlhsj2JPhEUMbc0vYat+lKUr+YFiIKa+bBA4EbAC0COsFKfnxco
X-Gm-Gg: AZFdTZdPYqYy6vdc6GUlEyVSbpKvorDh5dF5/c0VcFLZeIUtjWXKXGU7oDMe6tgh+bk
	A+XRPSWwkFV/GkLIImwAUxrmJfly4Y7tYUBf5AF/WRT3BF5VxwtJ7G2E8fiUt0D7xavBJgWwuLN
	YiTeU+SRO7vxvfkbSWXblUzvneClMedXx/6zf0gJPpRDHHdMyvHMr+dCOVoOYzcKsgNnqBv/XNy
	b5RjIIqt2JCbviFPgLg6AdkpwcvK8bTA5U/+cK0Trl7/8+V8OjRp+bOg5Dm3uNclH1l1WzJTzSI
	YxkFz+hR5+9LCpD+j1o3WKoaybtXaR/kHeSDrp+RzZnz6ukKgulytbkznORIpZWbkHwq7rkx3Ip
	mew7shdNOMklvm2ZqoeMMsYySBe3IlBBk2mTaostVpbu/B9G/Ij++xgF5uJw94xQ389BKhMeM6/
	Ub7yQ1iSFPxR/vj0DlAjQ1ybe+hoxKqVXnNLAnXmI0rZ6tKRYNaoTIXyi1x2zU/MOCcZg/er4D8
	rR7B5troddKMTxJ+KoPAwbIsmcud1NXHkhgh2TgQMp2ZJtSbg3SJ4YZ
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274864f8f.37.1797184752245;
        Sun, 13 Dec 2026 09:59:12 -0800 (PST)
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274841f8f.37.1797184751888;
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15279csm3916838f8f.7.2026.12.13.09.59.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Message-ID: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
Date: Sun, 13 Dec 2026 18:59:09 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-4-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +		thermal: thermal@d4018000 {
> +			compatible = "spacemit,k3-tsensor";
> +			reg = <0x0 0xd4018000 0x0 0x100>;
> +			interrupt-parent = <&saplic>;
> +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> +			clock-names = "core", "bus";

Cosmetic: the binding lists "interrupts" after the clocks, whereas the
dtsi places it before them. Aligning the property order would make
review easier.

-- 
Best regards,
Iker Pedrosa
