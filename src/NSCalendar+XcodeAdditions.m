#import <Foundation/NSCalendar+XcodeAdditions.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDate.h>
#import <Foundation/NSDateFormatter.h>
#import <Foundation/NSLocale.h>
#import <Foundation/NSTimeZone.h>

@implementation NSCalendar (XcodeAdditions)

#pragma mark - Symbols

- (NSDateFormatter *)_xcSymbolFormatter
{
    NSDateFormatter *formatter = [[[NSDateFormatter alloc] init] autorelease];
    NSLocale *locale = [self locale];
    if (locale != nil) {
        [formatter setLocale:locale];
    }
    [formatter setTimeZone:[self timeZone]];
    [formatter setCalendar:self];
    return formatter;
}

- (NSArray *)eraSymbols { return [[self _xcSymbolFormatter] eraSymbols]; }
- (NSArray *)longEraSymbols { return [[self _xcSymbolFormatter] longEraSymbols]; }
- (NSArray *)monthSymbols { return [[self _xcSymbolFormatter] monthSymbols]; }
- (NSArray *)shortMonthSymbols { return [[self _xcSymbolFormatter] shortMonthSymbols]; }
- (NSArray *)veryShortMonthSymbols { return [[self _xcSymbolFormatter] veryShortMonthSymbols]; }
- (NSArray *)standaloneMonthSymbols { return [[self _xcSymbolFormatter] standaloneMonthSymbols]; }
- (NSArray *)shortStandaloneMonthSymbols { return [[self _xcSymbolFormatter] shortStandaloneMonthSymbols]; }
- (NSArray *)veryShortStandaloneMonthSymbols { return [[self _xcSymbolFormatter] veryShortStandaloneMonthSymbols]; }
- (NSArray *)weekdaySymbols { return [[self _xcSymbolFormatter] weekdaySymbols]; }
- (NSArray *)shortWeekdaySymbols { return [[self _xcSymbolFormatter] shortWeekdaySymbols]; }
- (NSArray *)veryShortWeekdaySymbols { return [[self _xcSymbolFormatter] veryShortWeekdaySymbols]; }
- (NSArray *)standaloneWeekdaySymbols { return [[self _xcSymbolFormatter] standaloneWeekdaySymbols]; }
- (NSArray *)shortStandaloneWeekdaySymbols { return [[self _xcSymbolFormatter] shortStandaloneWeekdaySymbols]; }
- (NSArray *)veryShortStandaloneWeekdaySymbols { return [[self _xcSymbolFormatter] veryShortStandaloneWeekdaySymbols]; }
- (NSArray *)quarterSymbols { return [[self _xcSymbolFormatter] quarterSymbols]; }
- (NSArray *)shortQuarterSymbols { return [[self _xcSymbolFormatter] shortQuarterSymbols]; }
- (NSArray *)standaloneQuarterSymbols { return [[self _xcSymbolFormatter] standaloneQuarterSymbols]; }
- (NSArray *)shortStandaloneQuarterSymbols { return [[self _xcSymbolFormatter] shortStandaloneQuarterSymbols]; }
#pragma mark - Components

#pragma mark - Comparison

#pragma mark - Weekends (Saturday and Sunday)

#pragma mark - Matching

#pragma mark - Setting

@end
