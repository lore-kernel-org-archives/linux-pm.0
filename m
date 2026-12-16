Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386502;
	b=pxhjQS6RZ+WmQHbvrCQTQ0hlLnvuiKZksW1Q6x8nRMCI3EiPTmyG0BlK8DFxndeZP2Jv
	 U6o2MqTrgBekeJ6kg9C8IXDIIc+ZOrMwZlvttNASLiduoOkP2G5hl1pm0DEZrLEYQXa48
	 VGYfHnv+lXzT5wJb19lJSETODJpbZF0APnswb1rvbbd5gKr7LfQFmOXnY6sheMMGM5/+2
	 1Q0D4dxd5DLFJluS0jdTeiFYHOB/kgyMOHDyxeInp+ZuEaODrTqln98RZ5jdDdFG+FyeW
	 EjeO21UGi8ersb2AQdB16ndJJ1MS3u6MF0jCf7rI0EvcXDTByuvLbWLnVtJ1NdCOpkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tAdvfMT+wxa+YRa5iLgsgNLZ1vAf9mY47mm2ILGgDgI=;
	b=kRBV++T06CT1lAkP3My/6bHqTgO6IRVeZYuJ0TvQS8HtbzAsZsGHA+6dBj3mZPMwVmVQ
	 YMfm4ddsU7PV9wNnAnANXUNW6xYUUwr5UPK6KTBHaJNTgxAD7y6E/wbIo6a0TN+O1vnmh
	 AZbVlmtd6u2j8/bRAWW1pRVbc6lcXlEzw89pV+1ZTZBhUcoPMMqKXJx0bbXR8NAo3Yw4S
	 po1zgjVmwNQN4qo94ZoRi4FMYyoo2r7KIb7Wnh0lXbBaC8m9oHI3ETh1xeiPh2JAsU8aP
	 csqPAZ32XdZ0X61W/o7xbSB4JTaDk+B7eHAEHBqJTvtkycmCGADrveaPQamN2t8clDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQzqhDN9;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A37C606A31D;
	Wed, 16 Dec 2026 02:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A37C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQzqhDN9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797386502; x=1828922502;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uDq4pHpjiH1zUGFNp/FBW+FD2v4vp3dUrFobE7ZQirc=;
  b=hQzqhDN9NScIOxXEmFGwVfRDZOcOgwkUynh/1svDJLKzB/aYG+LqgtLi
   uHNk9+F63E1/tR/jBLEZ5BGrvJr8GxEz4HA48dMIaVy8blpNIdCWHq4bM
   6q3yly7leoYdbWekaYqmk5/0l4VFULMPs4MLQK+eOjShEmfbZ/yuQYhwz
   uneM/a1ZRcSCyG8rNWCnRHomJtn7dzo7ashlhR0EFwWDY6q9JkmWyQjbi
   yRB39Ea7i5/5s22CXvd51pFNoAadZJrGMSykGhphwujj1184eAYVnBGIr
   tMBYwxyQ2hdnE+G/UMYullVu0BPw/0v5P0OcdGFdwPFEBH7UKUckkNRiO
   A==;
X-CSE-ConnectionGUID: ZOPtanmTSqSFHzOkptu6Tw==
X-CSE-MsgGUID: VvJOaGUoRUCyF/vU4q4y5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="147236"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="147236"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:01:41 -0800
X-CSE-ConnectionGUID: A5UnpKYYTVei4P8w15RhtQ==
X-CSE-MsgGUID: Jz55zOqLQ5WxnxDf+k2aUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17435971"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 18:01:35 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdeKg-00000000KCh-2GMw;
	Wed, 16 Dec 2026 02:01:30 +0000
Date: Wed, 16 Dec 2026 10:01:05 +0800
From: kernel test robot <lkp@intel.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Andrea Arcangeli <aarcange@redhat.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Mel Gorman <mgorman@suse.de>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v2] hibernation: clear PG_reported before saving image
Message-ID: <20261216094402.JcVqKmuT-lkp@intel.com>
References: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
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
In-Reply-To: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>

Hi Michael,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc7 next-20261214]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Michael-S-Tsirkin/hibernation-clear-PG_reported-before-saving-image/20261214-080404
base:   linus/master
patch link:    https://lore.kernel.org/r/e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst%40redhat.com
patch subject: [PATCH v2] hibernation: clear PG_reported before saving image
config: x86_64-rhel-9.4-ltp (https://download.01.org/0day-ci/archive/20261216/20261216094402.JcVqKmuT-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216094402.JcVqKmuT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216094402.JcVqKmuT-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/power/snapshot.c: In function 'mark_free_pages':
>> kernel/power/snapshot.c:1280:25: error: implicit declaration of function 'ClearPageReported'; did you mean 'ClearPageReserved'? [-Wimplicit-function-declaration]
    1280 |                         ClearPageReported(page);
         |                         ^~~~~~~~~~~~~~~~~
         |                         ClearPageReserved


vim +1280 kernel/power/snapshot.c

  1243	
  1244	static void mark_free_pages(struct zone *zone)
  1245	{
  1246		unsigned long pfn, max_zone_pfn, page_count = WD_PAGE_COUNT;
  1247		struct list_head *free_list;
  1248		unsigned long flags;
  1249		unsigned int order;
  1250		struct page *page;
  1251	
  1252		if (zone_is_empty(zone))
  1253			return;
  1254	
  1255		spin_lock_irqsave(&zone->lock, flags);
  1256	
  1257		max_zone_pfn = zone_end_pfn(zone);
  1258		for_each_valid_pfn(pfn, zone->zone_start_pfn, max_zone_pfn) {
  1259			page = pfn_to_page(pfn);
  1260	
  1261			if (!--page_count) {
  1262				touch_nmi_watchdog();
  1263				page_count = WD_PAGE_COUNT;
  1264			}
  1265	
  1266			if (page_zone(page) != zone)
  1267				continue;
  1268	
  1269			if (!swsusp_page_is_forbidden(page))
  1270				swsusp_unset_page_free(page);
  1271		}
  1272	
  1273		for_each_free_list(free_list, zone, order) {
  1274			list_for_each_entry(page, free_list, buddy_list) {
  1275				unsigned long i;
  1276	
  1277				/*
  1278				 * Free page contents are not preserved across hibernation.
  1279				 */
> 1280				ClearPageReported(page);
  1281	
  1282				pfn = page_to_pfn(page);
  1283				for (i = 0; i < (1UL << order); i++) {
  1284					if (!--page_count) {
  1285						touch_nmi_watchdog();
  1286						page_count = WD_PAGE_COUNT;
  1287					}
  1288					swsusp_set_page_free(pfn_to_page(pfn + i));
  1289				}
  1290			}
  1291		}
  1292		spin_unlock_irqrestore(&zone->lock, flags);
  1293	}
  1294	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
